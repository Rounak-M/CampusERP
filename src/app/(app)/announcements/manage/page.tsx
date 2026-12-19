import Link from 'next/link';
import { AccessDenied } from '@/components/access-denied';
import { PageHeader } from '@/components/page-header';
import { Badge, statusVariant } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import { AdminTableEditor } from '@/features/admin/admin-table-editor';
import { DetailStack, DetailTable } from '@/features/detail/detail-ui';
import { safeRpc } from '@/features/shared/server-rpc';
import { canReadModule } from '@/lib/context';
import { formatDateTime } from '@/lib/format';
import { requireContext } from '@/lib/server-context';

export const dynamic = 'force-dynamic';

type ManagedAnnouncement = {
  announcement_id: number;
  title: string;
  type_name: string;
  department_name: string | null;
  audience_type: string;
  approval_status: string;
  publish_from: string;
  publish_to: string | null;
  is_mine: boolean;
  total_count: number;
};

/**
 * The announcement worklist.
 *
 * `announcements_manage` is SECURITY DEFINER and returns only the rows the
 * caller may act on, with an `is_mine` flag so the UI can tell "mine" from
 * "awaiting my decision".
 */
export default async function AnnouncementsManagePage() {
  const { ctx, supabase } = await requireContext();
  if (!canReadModule(ctx, 'COMMUNICATION')) {
    return <AccessDenied title="Manage announcements" reason="It belongs to the COMMUNICATION module, and your account does not have access to it." />;
  }

  const { data, error } = await safeRpc<ManagedAnnouncement[]>(supabase, 'announcements_manage', {
    p_limit: 50,
  });
  const rows = data ?? [];

  return (
    <>
      <PageHeader
        title="Manage announcements"
        description="Announcements you raised, and announcements awaiting your decision."
        actions={
          <Link href="/announcements">
            <Button variant="outline">Back to the feed</Button>
          </Link>
        }
      />

      <AdminTableEditor
        modules={['COMMUNICATION']}
        title="Manage announcements"
        description="Add, edit and remove the announcement types behind this screen. Every change is written through the database and audited."
      />

      <DetailStack>
        {error && (
          <p className="rounded-md border border-danger-border bg-danger-soft p-2 text-sm text-danger" role="alert">
            {error}
          </p>
        )}

        <DetailTable
          title="Worklist"
          rows={rows}
          rowKey={(r) => String(r.announcement_id)}
          emptyTitle="Nothing to manage"
          emptyDescription="Announcements you raise, and those awaiting your approval, appear here."
          columns={[
            { key: 'title', header: 'Title', render: (r) => r.title },
            { key: 'type', header: 'Type', render: (r) => r.type_name },
            { key: 'department', header: 'Department', render: (r) => r.department_name ?? '—' },
            { key: 'audience', header: 'Audience', render: (r) => r.audience_type },
            {
              key: 'status',
              header: 'Status',
              render: (r) => <Badge variant={statusVariant(r.approval_status)}>{r.approval_status}</Badge>,
            },
            {
              key: 'mine',
              header: 'Raised by me',
              render: (r) => (r.is_mine ? <Badge variant="info">Mine</Badge> : '—'),
            },
            { key: 'from', header: 'Publish from', render: (r) => formatDateTime(r.publish_from) },
            { key: 'to', header: 'Publish to', render: (r) => formatDateTime(r.publish_to) },
          ]}
        />
      </DetailStack>
    </>
  );
}
