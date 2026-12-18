'use client';

import { useEffect } from 'react';
import { StatusScreen } from '@/components/status-screen';
import { Button } from '@/components/ui/button';

/**
 * The route-level error boundary.
 *
 * A database or network failure must never leave a blank page: the error is shown
 * with a way to retry, and the digest is kept so a report can be traced back to
 * the server-side log.
 */
export default function AppError({ error, reset }: { error: Error & { digest?: string }; reset: () => void }) {
  useEffect(() => {
    console.error(error);
  }, [error]);

  return (
    <StatusScreen title="This page could not be loaded" actions={<Button onClick={reset}>Try again</Button>}>
      <p>This is usually a temporary database or network problem. Try again in a moment.</p>
      {error.digest && <p className="mt-2 text-xs">Reference: {error.digest}</p>}
    </StatusScreen>
  );
}
