import { AccessDenied } from '@/components/access-denied';
import { PageHeader, StatTile } from '@/components/page-header';
import { Badge } from '@/components/ui/badge';
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { ApiGatewaysExplorer } from '@/features/docs/api-gateways-client';
import { PLATFORM_GATEWAYS, RPC_GATEWAYS, RPC_GROUPS } from '@/features/docs/api-gateways-data';
import { canReadModule } from '@/lib/context';
import { formatNumber } from '@/lib/format';
import { requireContext } from '@/lib/server-context';

export const dynamic = 'force-dynamic';

export default async function ApiGatewaysPage() {
  const { ctx } = await requireContext();
  if (!canReadModule(ctx, 'IAM')) {
    return (
      <AccessDenied
        title="API Gateways"
        reason="This catalogue belongs to the IAM module, and your account does not have access to it."
      />
    );
  }

  const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL ?? '';
  const definerCount = RPC_GATEWAYS.filter((r) => r.security === 'DEFINER').length;
  const anonCount = RPC_GATEWAYS.filter((r) => r.anon).length;

  return (
    <>
      <PageHeader
        title="API Gateways"
        description="Every HTTP gateway and PostgreSQL RPC endpoint exposed by SIMS / Campus ERP. Markdown copy: docs/api-gateways.md."
      />

      <div className="grid grid-cols-2 gap-3 sm:gap-4 lg:grid-cols-4">
        <StatTile label="Platform gateways" value={formatNumber(PLATFORM_GATEWAYS.length)} />
        <StatTile label="Exposed RPCs" value={formatNumber(RPC_GATEWAYS.length)} />
        <StatTile label="SECURITY DEFINER" value={formatNumber(definerCount)} />
        <StatTile label="Anonymous-callable" value={formatNumber(anonCount)} tone={anonCount > 0 ? 'warning' : 'success'} />
      </div>

      <section className="mt-6">
        <Card>
          <CardHeader>
            <CardTitle>Platform &amp; Next.js Gateways</CardTitle>
            <CardDescription>
              Connected Supabase backend: <span className="font-mono text-xs">{supabaseUrl || 'not configured'}</span>
            </CardDescription>
          </CardHeader>
          <CardContent>
            <Table>
              <TableHeader>
                <TableRow>
                  <TableHead>Gateway</TableHead>
                  <TableHead>Method</TableHead>
                  <TableHead>Path / Template</TableHead>
                  <TableHead>Auth</TableHead>
                  <TableHead>Purpose</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {PLATFORM_GATEWAYS.map((g) => (
                  <TableRow key={g.gateway}>
                    <TableCell className="font-medium whitespace-nowrap">{g.gateway}</TableCell>
                    <TableCell>
                      <Badge variant="muted">{g.method}</Badge>
                    </TableCell>
                    <TableCell className="font-mono text-xs">{g.path}</TableCell>
                    <TableCell className="whitespace-nowrap text-xs">{g.auth}</TableCell>
                    <TableCell className="text-xs text-muted-foreground">{g.purpose}</TableCell>
                  </TableRow>
                ))}
              </TableBody>
            </Table>
          </CardContent>
        </Card>
      </section>

      <section className="mt-6">
        <ApiGatewaysExplorer rpcs={RPC_GATEWAYS} groups={RPC_GROUPS} supabaseUrl={supabaseUrl} />
      </section>
    </>
  );
}
