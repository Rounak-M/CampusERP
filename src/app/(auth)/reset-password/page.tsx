'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { AuthFrame, AuthMark } from '@/components/auth-frame';
import { Button } from '@/components/ui/button';
import { ErrorPanel } from '@/components/ui/empty-state';
import { Input, Label } from '@/components/ui/input';
import { createClient } from '@/lib/supabase/client';
import { newPasswordSchema } from '@/lib/validation';

export default function ResetPasswordPage() {
  const router = useRouter();
  const [ready, setReady] = useState(false);
  const [password, setPassword] = useState('');
  const [confirm, setConfirm] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  useEffect(() => {
    // Supabase puts the recovery token in the URL fragment; the client picks it up
    // and establishes a recovery session before the password can be changed.
    const supabase = createClient();
    let cancelled = false;
    void supabase.auth.getSession().then(() => {
      if (!cancelled) setReady(true);
    });
    return () => {
      cancelled = true;
    };
  }, []);

  async function onSubmit(event: React.FormEvent) {
    event.preventDefault();
    setError(null);

    const parsed = newPasswordSchema.safeParse({ password, confirm });
    if (!parsed.success) {
      setError(parsed.error.issues[0]?.message ?? 'Check the form and try again.');
      return;
    }

    setBusy(true);
    const supabase = createClient();
    const { error: updateError } = await supabase.auth.updateUser({
      password: parsed.data.password,
    });
    setBusy(false);
    if (updateError) {
      setError(updateError.message);
      return;
    }
    router.replace('/dashboard');
    router.refresh();
  }

  return (
    <AuthFrame>
      <AuthMark />
      <h1 className="font-serif text-3xl font-semibold tracking-tight">Choose a new password</h1>

      {!ready ? (
        <p className="mt-4 text-sm text-muted-foreground">Checking your reset link…</p>
      ) : (
        <form onSubmit={onSubmit} className="mt-6 space-y-5" noValidate>
          <div className="space-y-1.5">
            <Label htmlFor="password">New password</Label>
            <Input
              id="password"
              name="password"
              type="password"
              autoComplete="new-password"
              required
              value={password}
              onChange={(e) => setPassword(e.target.value)}
            />
            <p className="text-xs text-muted-foreground">
              At least 10 characters, with an upper-case letter, a lower-case letter and a digit.
            </p>
          </div>
          <div className="space-y-1.5">
            <Label htmlFor="confirm">Repeat the new password</Label>
            <Input
              id="confirm"
              name="confirm"
              type="password"
              autoComplete="new-password"
              required
              value={confirm}
              onChange={(e) => setConfirm(e.target.value)}
            />
          </div>

          {error && <ErrorPanel message={error} />}

          <Button type="submit" className="w-full" disabled={busy}>
            {busy ? 'Saving…' : 'Save new password'}
          </Button>
        </form>
      )}

      <p className="mt-8 text-sm">
        <Link href="/login" className="font-medium text-primary underline-offset-4 hover:underline">
          Back to sign in
        </Link>
      </p>
    </AuthFrame>
  );
}
