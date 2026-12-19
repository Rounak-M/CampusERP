'use client';

import { useMemo, useState } from 'react';
import { Badge } from '@/components/ui/badge';
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card';
import { Input, Label, Select } from '@/components/ui/input';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import type { RpcGateway } from '@/features/docs/api-gateways-data';

export function ApiGatewaysExplorer({
  rpcs,
  groups,
  supabaseUrl,
}: {
  rpcs: RpcGateway[];
  groups: string[];
  supabaseUrl: string;
}) {
  const [query, setQuery] = useState('');
  const [group, setGroup] = useState('ALL');
  const [access, setAccess] = useState<'ALL' | 'ANON' | 'DEFINER' | 'INVOKER'>('ALL');

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    return rpcs.filter((r) => {
      if (group !== 'ALL' && r.group !== group) return false;
      if (access === 'ANON' && !r.anon) return false;
      if (access === 'DEFINER' && r.security !== 'DEFINER') return false;
      if (access === 'INVOKER' && r.security !== 'INVOKER') return false;
      if (!q) return true;
      return (
        r.name.toLowerCase().includes(q) ||
        r.group.toLowerCase().includes(q) ||
        r.args.toLowerCase().includes(q)
      );
    });
  }, [rpcs, query, group, access]);

  return (
    <Card>
      <CardHeader>
        <CardTitle>RPC Gateway Endpoints ({filtered.length})</CardTitle>
        <CardDescription>
          Full base URL: <span className="font-mono text-xs">{supabaseUrl || '<NEXT_PUBLIC_SUPABASE_URL>'}/rest/v1/rpc/&lt;function&gt;</span>
        </CardDescription>
      </CardHeader>
      <CardContent className="space-y-4">
        <div className="flex flex-wrap items-end gap-3">
          <div className="min-w-[14rem] flex-1 space-y-1.5">
            <Label htmlFor="gw-q">Search</Label>
            <Input
              id="gw-q"
              type="search"
              placeholder="Function name, module, or argument…"
              value={query}
              onChange={(e) => setQuery(e.target.value)}
            />
          </div>
          <div className="min-w-[14rem] space-y-1.5">
            <Label htmlFor="gw-group">Module group</Label>
            <Select id="gw-group" value={group} onChange={(e) => setGroup(e.target.value)}>
              <option value="ALL">All groups ({groups.length})</option>
              {groups.map((g) => (
                <option key={g} value={g}>
                  {g}
                </option>
              ))}
            </Select>
          </div>
          <div className="min-w-[11rem] space-y-1.5">
            <Label htmlFor="gw-access">Filter</Label>
            <Select
              id="gw-access"
              value={access}
              onChange={(e) => setAccess(e.target.value as 'ALL' | 'ANON' | 'DEFINER' | 'INVOKER')}
            >
              <option value="ALL">All access modes</option>
              <option value="ANON">Anonymous allowed</option>
              <option value="DEFINER">SECURITY DEFINER</option>
              <option value="INVOKER">SECURITY INVOKER</option>
            </Select>
          </div>
        </div>

        <Table>
          <TableHeader>
            <TableRow>
              <TableHead>Group</TableHead>
              <TableHead>Endpoint</TableHead>
              <TableHead>Arguments</TableHead>
              <TableHead>Security</TableHead>
              <TableHead>Access</TableHead>
            </TableRow>
          </TableHeader>
          <TableBody>
            {filtered.length === 0 ? (
              <TableRow>
                <TableCell colSpan={5} className="py-8 text-center text-sm text-muted-foreground">
                  No API endpoints match your filters.
                </TableCell>
              </TableRow>
            ) : (
              filtered.map((r) => (
                <TableRow key={`${r.name}(${r.args})`}>
                  <TableCell className="whitespace-nowrap text-xs text-muted-foreground">{r.group}</TableCell>
                  <TableCell className="font-mono text-xs">
                    <span className="mr-1.5 rounded bg-muted px-1 py-0.5 text-[10px] font-semibold">POST</span>
                    /rest/v1/rpc/{r.name}
                  </TableCell>
                  <TableCell className="max-w-[20rem] truncate font-mono text-xs text-muted-foreground" title={r.args}>
                    {r.args || '—'}
                  </TableCell>
                  <TableCell>
                    <Badge variant={r.security === 'DEFINER' ? 'info' : 'muted'}>{r.security}</Badge>
                  </TableCell>
                  <TableCell>
                    {r.anon ? (
                      <Badge variant="warning">anon + auth</Badge>
                    ) : (
                      <Badge variant="success">authenticated</Badge>
                    )}
                  </TableCell>
                </TableRow>
              ))
            )}
          </TableBody>
        </Table>
      </CardContent>
    </Card>
  );
}
