import { redirect } from 'next/navigation';
import { AccessDenied } from '@/components/access-denied';
import { canReadModule } from '@/lib/context';
import { requireContext } from '@/lib/server-context';

export const dynamic = 'force-dynamic';

/** /results is the nav entry point (module 10); the grades screen lives at /results/grades. */
export default async function ResultsIndex() {
  const { ctx } = await requireContext();
  if (!canReadModule(ctx, 'RESULT')) {
    return <AccessDenied title="Results" reason="It belongs to the RESULT module, and your account does not have access to it." />;
  }
  redirect('/results/grades');
}
