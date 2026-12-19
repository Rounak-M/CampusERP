import { PageHeader } from '@/components/page-header';
import { EmptyState } from '@/components/ui/empty-state';

/**
 * Shared page-level refusal view matching the sidebar's visibility rules.
 *
 * The database remains the enforcement boundary; this prevents typed URLs from
 * opening module chrome, empty admin forms, or management buttons for accounts
 * that do not hold access to the screen.
 */
export function AccessDenied({
  title,
  description,
  reason = 'Your account does not have access to this screen.',
}: {
  title: string;
  description?: string;
  reason?: string;
}) {
  return (
    <>
      <PageHeader title={title} description={description} />
      <EmptyState title="This screen is not open to your account" description={reason} />
    </>
  );
}
