'use client';

import { useState } from 'react';
import Link from 'next/link';
import { AuthFrame, AuthMark } from '@/components/auth-frame';
import { Button } from '@/components/ui/button';
import { ErrorPanel } from '@/components/ui/empty-state';
import { Input, Label } from '@/components/ui/input';
import { createClient } from '@/lib/supabase/client';
import { forgotSchema } from '@/lib/validation';

export default function ForgotPasswordPage() {
  const [email, setEmail] = useState('');
  const [sent, setSent] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  async function onSubmit(event: React.FormEvent) {
    event.preventDefault();
    setError(null);

    const parsed = forgotSchema.safeParse({ email });
    if (!parsed.success) {
      setError(parsed.error.issues[0]?.message ?? 'Enter a valid email address.');
      return;
    }

    setBusy(true);
    const supabase = createClient();
    const { error: resetError } = await supabase.auth.resetPasswordForEmail(parsed.data.email, {
      redirectTo: `${window.location.origin}/reset-password`,
    });
    setBusy(false);
    if (resetError) {
      setError(resetError.message);
      return;
    }
    // Always report success: revealing whether an address exists would leak account data.
    setSent(true);
  }

  return (
    <AuthFrame>
      <AuthMark />
      <h1 className="font-serif text-3xl font-semibold tracking-tight">Reset your password</h1>

      {sent ? (
        <p className="mt-4 text-sm text-muted-foreground">
          If that address has an account, a reset link is on its way. Follow the link to choose a new password.
        </p>
      ) : (
        <form onSubmit={onSubmit} className="mt-6 space-y-5" noValidate>
          <p className="text-sm text-muted-foreground">Enter the email address you sign in with.</p>
          <div className="space-y-1.5">
            <Label htmlFor="email">Email</Label>
            <Input
              id="email"
              name="email"
              type="email"
              autoComplete="email"
              required
              value={email}
              onChange={(e) => setEmail(e.target.value)}
            />
          </div>

          {error && <ErrorPanel message={error} />}

          <Button type="submit" className="w-full" disabled={busy}>
            {busy ? 'Sending…' : 'Send reset link'}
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
