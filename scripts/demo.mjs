#!/usr/bin/env node
/**
 * One command to run the demo locally.
 *
 *   npm run demo          start the database (first run: build and fill it), then the site
 *   npm run demo:reset    rebuild the database from the migrations and reload the demo data
 *   npm run demo:stop     stop the database containers
 *
 * What it does:
 *   1. checks that Docker is running (on Windows it starts Docker Desktop if it can),
 *   2. starts a local Supabase (Postgres, Auth, REST, Storage) from supabase/migrations,
 *   3. writes the local URL and key into .env.local,
 *   4. loads supabase/demo/demo-data.sql the first time (demo data + three test accounts),
 *   5. starts the Next.js dev server on http://localhost:3000.
 *
 * Needs: Node 20+, Docker Desktop, and `npm install` once.
 */
import { spawn, spawnSync } from 'node:child_process';
import { existsSync, readFileSync, writeFileSync } from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const mode = process.argv[2] ?? 'start';
const isWindows = process.platform === 'win32';

// Only the services the app uses; the others (Studio, Realtime, analytics, ...)
// would add gigabytes of images and minutes of start-up for nothing.
const EXCLUDE = 'studio,imgproxy,edge-runtime,logflare,vector,realtime,postgres-meta,supavisor,mailpit,inbucket';

const projectId = /^project_id\s*=\s*"([^"]+)"/m.exec(readFileSync(path.join(root, 'supabase', 'config.toml'), 'utf8'))?.[1];
const dbContainer = `supabase_db_${projectId}`;
const DEMO_DATA = path.join(root, 'supabase', 'demo', 'demo-data.sql');

const say = (msg) => console.log(`\x1b[32m›\x1b[0m ${msg}`);
const fail = (msg) => {
  console.error(`\x1b[31m✗\x1b[0m ${msg}`);
  process.exit(1);
};

function run(cmd, args, opts = {}) {
  return spawnSync(cmd, args, { cwd: root, encoding: 'utf8', ...opts });
}

/**
 * `npx` is a script on Windows and needs a shell there. The arguments are fixed
 * words with no spaces, so they are joined into one command line.
 */
function npx(args, opts = {}) {
  return isWindows
    ? spawnSync(['npx', ...args].join(' '), { cwd: root, encoding: 'utf8', shell: true, ...opts })
    : spawnSync('npx', args, { cwd: root, encoding: 'utf8', ...opts });
}

function supabase(args, opts) {
  return npx(['supabase', ...args], opts);
}

function dockerRunning() {
  return run('docker', ['info', '--format', '{{.ServerVersion}}']).status === 0;
}

async function ensureDocker() {
  if (dockerRunning()) return;
  const desktop = 'C:\\Program Files\\Docker\\Docker\\Docker Desktop.exe';
  if (isWindows && existsSync(desktop)) {
    say('Starting Docker Desktop…');
    spawn(desktop, [], { detached: true, stdio: 'ignore' }).unref();
    for (let i = 0; i < 60; i++) {
      await new Promise((r) => setTimeout(r, 3000));
      if (dockerRunning()) return;
    }
  }
  fail('Docker is not running. Start Docker Desktop, wait until it says "Engine running", then run this again.');
}

function startDatabase() {
  say('Starting the local database (the first run downloads the images and can take a few minutes)…');
  const res = supabase(['start', '-x', EXCLUDE], { stdio: 'inherit' });
  if (res.status !== 0) fail('The local database did not start. See the messages above.');
}

/** The local URL and publishable key, from `supabase status`. */
function localKeys() {
  const res = supabase(['status', '-o', 'env']);
  const env = Object.fromEntries(
    (res.stdout ?? '')
      .split(/\r?\n/)
      .map((line) => /^([A-Z_]+)="?(.*?)"?$/.exec(line.trim()))
      .filter(Boolean)
      .map((m) => [m[1], m[2]]),
  );
  const url = env.API_URL;
  const key = env.PUBLISHABLE_KEY || env.ANON_KEY;
  if (!url || !key) fail('Could not read the local database keys from `supabase status`.');
  return { url, key };
}

/** Write the two public settings into .env.local, keeping any other lines. */
function writeEnv({ url, key }) {
  const file = path.join(root, '.env.local');
  const wanted = { NEXT_PUBLIC_SUPABASE_URL: url, NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY: key };
  const lines = existsSync(file) ? readFileSync(file, 'utf8').split(/\r?\n/) : ['# Written by `npm run demo` for the local database.'];
  for (const [name, value] of Object.entries(wanted)) {
    const i = lines.findIndex((l) => l.startsWith(`${name}=`));
    if (i >= 0) lines[i] = `${name}=${value}`;
    else lines.push(`${name}=${value}`);
  }
  writeFileSync(file, lines.filter((l, i, a) => l !== '' || i < a.length - 1).join('\n') + '\n');
}

function psql(sql) {
  return run('docker', ['exec', dbContainer, 'psql', '-U', 'postgres', '-d', 'postgres', '-tAc', sql]);
}

function hasDemoData() {
  const res = psql("select count(*) from auth.users where email = 'sims.test.admin@gmail.com'");
  return res.status === 0 && res.stdout.trim() === '1';
}

function loadDemoData() {
  say('Loading the demo data and the test accounts…');
  const res = spawnSync('docker', ['exec', '-i', dbContainer, 'psql', '-q', '-U', 'supabase_admin', '-d', 'postgres'], {
    cwd: root,
    input: readFileSync(DEMO_DATA),
    encoding: 'utf8',
    maxBuffer: 64 * 1024 * 1024,
  });
  if (res.status !== 0 || /ERROR/.test(res.stderr ?? '')) fail(`Loading the demo data failed:\n${res.stderr}`);
}

function banner() {
  console.log(`
\x1b[1mSIMS · Campus ERP is starting on http://localhost:3000\x1b[0m

  Sign in with any of these (password \x1b[1mSimsTest@2026\x1b[0m):
    sims.test.admin@gmail.com      administrator, sees everything
    sims.test.employee@gmail.com   faculty member
    sims.test.student@gmail.com    student

  Stop the site with Ctrl+C. The database keeps running; \`npm run demo:stop\` stops it.
`);
}

async function main() {
  if (mode === 'stop') {
    supabase(['stop'], { stdio: 'inherit' });
    return;
  }

  await ensureDocker();
  startDatabase();

  if (mode === 'reset') {
    say('Rebuilding the database from the migrations…');
    const res = supabase(['db', 'reset'], { stdio: 'inherit' });
    if (res.status !== 0) fail('The database reset failed.');
  }

  writeEnv(localKeys());
  if (!hasDemoData()) loadDemoData();
  else say('Demo data already loaded.');

  if (mode === 'reset') {
    say('Done. Run `npm run demo` to start the site.');
    return;
  }

  banner();
  const dev = isWindows
    ? spawn('npx next dev -p 3000', { cwd: root, stdio: 'inherit', shell: true })
    : spawn('npx', ['next', 'dev', '-p', '3000'], { cwd: root, stdio: 'inherit' });
  dev.on('exit', (code) => process.exit(code ?? 0));
}

main();
