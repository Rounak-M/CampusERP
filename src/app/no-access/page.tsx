import Link from 'next/link';
import { StatusScreen } from '@/components/status-screen';
import { buttonVariants } from '@/components/ui/button';

export const dynamic = 'force-dynamic';

/**
 * The account is authenticated with Supabase but has no `user_account` row,
 * so the database resolves no identity and every policy denies.
 */
export default function NoAccessPage() {
  return (
    <StatusScreen
      fullHeight
      title="No SIMS account"
      actions={
        <>
          <form action="/auth/signout" method="post">
            <button type="submit" className={buttonVariants({ variant: 'outline' })}>
              Use another account
            </button>
          </form>
          <Link href="/login" className={buttonVariants({ variant: 'ghost' })}>
            Go to sign in
          </Link>
        </>
      }
    >
      You are signed in, but this sign-in is not linked to a SIMS user account. Ask an administrator to provision your
      account and assign your role.
    </StatusScreen>
  );
}
