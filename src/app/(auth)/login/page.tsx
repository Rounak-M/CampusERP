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
  const [busy, setBusy] = useState(false);

  async function onSubmit(event: React.FormEvent) {
    event.preventDefault();
    setError(null);

    const parsed = loginSchema.safeParse({ email, password });
    if (!parsed.success) {
      setError(parsed.error.issues[0]?.message ?? 'Check the form and try again.');
      return;
    }

    setBusy(true);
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
      setBusy(false);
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
          {busy ? 'Signing in…' : 'Sign in'}
        </Button>
      </form>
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
