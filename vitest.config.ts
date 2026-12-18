import path from 'node:path';
import { defineConfig } from 'vitest/config';

export default defineConfig({
  resolve: { alias: { '@': path.resolve(import.meta.dirname, 'src') } },
  test: {
    include: ['tests/**/*.test.ts', 'src/**/*.test.ts'],
    // The database suites build an embedded Postgres with every migration in
    // `beforeAll`, which takes longer than the 10 s default on a slower machine.
    hookTimeout: 60_000,
  },
});
