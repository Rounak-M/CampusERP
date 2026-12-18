import Link from 'next/link';
import { StatusScreen } from '@/components/status-screen';
import { buttonVariants } from '@/components/ui/button';

export default function NotFound() {
  return (
    <StatusScreen
      code="404"
      title="Page not found"
      actions={
        <Link href="/dashboard" className={buttonVariants({ variant: 'outline' })}>
          Back to the dashboard
        </Link>
      }
    >
      The page you asked for does not exist, or your role cannot see it.
    </StatusScreen>
  );
}
