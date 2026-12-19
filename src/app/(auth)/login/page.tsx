'use client';

import { Suspense, useState } from 'react';
import Link from 'next/link';
import { useRouter, useSearchParams } from 'next/navigation';
import { AuthFrame, AuthMark } from '@/components/auth-frame';
import { Button } from '@/components/ui/button';
import { ErrorPanel } from '@/components/ui/empty-state';
import { Input, Label } from '@/components/ui/input';
import { createClient } from '@/lib/supabase/client';
import { loginSchema } from '@/lib/validation';
import { safeNextPath } from '@/lib/utils';

const PRESENTATION_PASSWORD = 'SimsTest@2026';

const PRESENTATION_ACCOUNTS = [
  { label: 'Admin', role: 'SUPER_ADMIN', email: 'sims.test.admin@gmail.com' },
  { label: 'Faculty', role: 'FACULTY', email: 'sims.test.employee@gmail.com' },
  { label: 'Student', role: 'STUDENT', email: 'sims.test.student@gmail.com' },
] as const;

// Show one-click demo buttons on a local Supabase instance, or when explicitly
// opted in via NEXT_PUBLIC_SHOW_PRESENTATION_LOGINS=true for a demo environment.
const SHOW_PRESENTATION_LOGINS =
  process.env.NEXT_PUBLIC_SHOW_PRESENTATION_LOGINS === 'true' ||
  /^https?:\/\/(127\.0\.0\.1|localhost)(:\d+)?(\/|$)/i.test(process.env.NEXT_PUBLIC_SUPABASE_URL ?? '');

/**
 * The sign-in card.
 *
 * `useSearchParams()` opts a route out of static prerendering, so the part of
 * the page that reads the query string lives behind a Suspense boundary and
 * the card itself is rendered as the fallback.
 */
function LoginCard({ next }: { next: string }) {
  const router = useRouter();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [busyKey, setBusyKey] = useState<string | null>(null);
  const busy = busyKey !== null;

  async function signIn(credentials: { email: string; password: string }, key: string) {
    setError(null);
    const parsed = loginSchema.safeParse(credentials);
    if (!parsed.success) {
      setError(parsed.error.issues[0]?.message ?? 'Check the form and try again.');
      return;
    }

    setBusyKey(key);
    const supabase = createClient();
    const { error: signInError } = await supabase.auth.signInWithPassword(parsed.data);
    if (signInError) {
      // The login audit records the failed attempt; the database throttles it.
      // A failure to record must never hide the sign-in error itself.
      const reason = /not confirmed/i.test(signInError.message) ? 'EMAIL_NOT_CONFIRMED' : 'INVALID_CREDENTIALS';
      await supabase.rpc('auth_failure_record', { p_username: parsed.data.email, p_reason: reason }).then(
        () => undefined,
        () => undefined,
      );
      setError(signInError.message);
      setBusyKey(null);
      return;
    }
    // Record the successful sign-in, which "Recent sign-ins" and the login
    // audit read. Best effort: the user is signed in either way.
    await supabase.rpc('auth_login_record').then(
      () => undefined,
      () => undefined,
    );
    router.replace(next);
    router.refresh();
  }

  async function onSubmit(event: React.FormEvent) {
    event.preventDefault();
    await signIn({ email, password }, 'form');
  }

  return (
    <AuthFrame>
      <AuthMark />
      <h1 className="font-serif text-3xl font-semibold tracking-tight">SIMS</h1>
      <p className="mt-2 text-[15px] text-muted-foreground">Sign in with your college email to continue.</p>

      <form onSubmit={onSubmit} className="mt-8 space-y-5" noValidate>
        <div className="space-y-1.5">
          <Label htmlFor="email">Email</Label>
          <Input
            id="email"
            name="email"
            type="email"
            autoComplete="email"
            placeholder="name@college.edu"
            className="h-10"
            required
            value={email}
            onChange={(e) => setEmail(e.target.value)}
          />
        </div>
        <div className="space-y-1.5">
          <div className="flex items-baseline justify-between">
            <Label htmlFor="password">Password</Label>
            <Link
              href="/forgot-password"
              className="text-[13px] font-medium text-primary underline-offset-4 hover:underline"
            >
              Forgot password?
            </Link>
          </div>
          <Input
            id="password"
            name="password"
            type="password"
            autoComplete="current-password"
            className="h-10"
            required
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </div>

        {error && <ErrorPanel message={error} />}

        <Button type="submit" size="lg" className="w-full" disabled={busy}>
          {busyKey === 'form' ? 'Signing in…' : 'Sign in'}
        </Button>
      </form>

      {SHOW_PRESENTATION_LOGINS ? (
        <section aria-labelledby="presentation-logins-heading" className="mt-8 border-t border-border pt-6">
          <h2 id="presentation-logins-heading" className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
            Presentation logins
          </h2>
          <div className="mt-3 grid gap-2">
            {PRESENTATION_ACCOUNTS.map((account) => (
              <Button
                key={account.email}
                type="button"
                variant="outline"
                className="h-auto w-full justify-between px-3 py-2 text-left"
                disabled={busy}
                onClick={() => signIn({ email: account.email, password: PRESENTATION_PASSWORD }, account.email)}
              >
                <span className="flex flex-col">
                  <span className="text-sm font-medium">
                    {busyKey === account.email ? `Signing in as ${account.label}…` : account.label}
                  </span>
                  <span className="text-xs font-normal text-muted-foreground">{account.email}</span>
                </span>
                <span className="font-mono text-[11px] text-muted-foreground">{account.role}</span>
              </Button>
            ))}
          </div>
        </section>
      ) : null}
    </AuthFrame>
  );
}

/** Reads the `next` query parameter and hands it to the card. */
function LoginForm() {
  const params = useSearchParams();
  return <LoginCard next={safeNextPath(params.get('next'))} />;
}

export default function LoginPage() {
  return (
    <Suspense fallback={<LoginCard next="/dashboard" />}>
      <LoginForm />
    </Suspense>
  );
}
