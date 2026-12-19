import { BookOpenCheck, CalendarCheck, CircleDollarSign, ClipboardList, GraduationCap, LayoutGrid, ListChecks, Trophy } from 'lucide-react';
import Link from 'next/link';
import { PageHeader, StatTile } from '@/components/page-header';
import { Badge, statusVariant } from '@/components/ui/badge';
import { buttonVariants } from '@/components/ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { EmptyState } from '@/components/ui/empty-state';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table';
import { loadDashboardStats, loadStudentDashboard, readableModuleList } from '@/features/dashboard-stats';
import { canReadModule } from '@/lib/context';
import { displayName, formatMoney, humanise, formatNumber, formatPercent, formatTime } from '@/lib/format';
import { requireContext } from '@/lib/server-context';

export const dynamic = 'force-dynamic';

const BAR_TONE: Record<string, string> = {
  success: 'bg-success',
  warning: 'bg-[#c98a1e]',
  destructive: 'bg-danger',
  info: 'bg-info',
  muted: 'bg-border-strong',
  default: 'bg-primary',
  secondary: 'bg-border-strong',
  outline: 'bg-border-strong',
};

function StatusBreakdown({ title, rows }: { title: string; rows: { label: string; n: number }[] }) {
  const total = rows.reduce((a, r) => a + r.n, 0);
  return (
    <Card>
      <CardHeader className="flex-row items-baseline justify-between">
        <CardTitle>{title}</CardTitle>
        {rows.length > 0 ? <span className="text-xs tabular-nums text-muted-foreground">{formatNumber(total)} total</span> : null}
      </CardHeader>
      <CardContent>
        {rows.length === 0 ? (
          <p className="text-sm text-muted-foreground">No data visible to you.</p>
        ) : (
          <ul className="space-y-3">
            {rows.map((r) => {
              const tone = statusVariant(r.label) ?? 'muted';
              const share = total > 0 ? (100 * r.n) / total : 0;
              return (
                <li key={r.label}>
                  <div className="flex items-center justify-between gap-3">
                    <Badge variant={tone}>{r.label}</Badge>
                    <span className="text-sm font-medium tabular-nums">{formatNumber(r.n)}</span>
                  </div>
                  <div className="mt-1.5 h-1.5 overflow-hidden rounded-full bg-muted" aria-hidden>
                    <div className={`h-full rounded-full ${BAR_TONE[tone] ?? 'bg-primary'}`} style={{ width: `${Math.max(share, 2)}%` }} />
                  </div>
                </li>
              );
            })}
          </ul>
        )}
      </CardContent>
    </Card>
  );
}

/** Monthly collections as a simple column chart, with the figures written out. */
function monthLabel(value: string): string {
  const d = new Date(value);
  return Number.isNaN(d.getTime()) ? value : d.toLocaleDateString('en-IN', { month: 'short', year: 'numeric', timeZone: 'UTC' });
}

function CollectionChart({ rows }: { rows: { month: string; collected: number; payments: number }[] }) {
  const max = Math.max(...rows.map((r) => r.collected), 1);
  if (rows.every((r) => r.collected === 0)) {
    return <EmptyState title="No fees collected in the last six months" description="Payments appear here month by month as they are recorded." />;
  }
  return (
    <div>
      <div className="flex h-44 items-end gap-3" role="img" aria-label="Fee collected per month">
        {rows.map((m) => (
          <div key={m.month} className="flex h-full min-w-0 flex-1 flex-col items-center justify-end gap-1.5">
            <span className="truncate text-[11px] tabular-nums text-muted-foreground">{formatMoney(m.collected)}</span>
            <div className="w-full max-w-12 rounded-t-[4px] bg-primary" style={{ height: `${Math.max((100 * m.collected) / max, 2)}%` }} />
          </div>
        ))}
      </div>
      <div className="mt-2 flex gap-3 border-t border-border pt-2">
        {rows.map((m) => (
          <div key={m.month} className="min-w-0 flex-1 text-center">
            <div className="truncate text-xs font-medium">{monthLabel(m.month)}</div>
            <div className="truncate text-[11px] text-muted-foreground">{formatNumber(m.payments)} payments</div>
          </div>
        ))}
      </div>
    </div>
  );
}

export default async function DashboardPage() {
  const { ctx, supabase } = await requireContext();

  if (ctx.student_id !== null) {
    const student = await loadStudentDashboard(supabase);
    const totalConducted = student.attendance.reduce((a, c) => a + c.conducted, 0);
    const totalPresent = student.attendance.reduce((a, c) => a + c.present, 0);
    const overall = totalConducted > 0 ? (100 * totalPresent) / totalConducted : null;

    return (
      <>
        <PageHeader title={`Welcome, ${displayName(ctx.username)}`} description="Your attendance, classes and results at a glance." />
        <div className="grid grid-cols-2 gap-3 sm:gap-4 lg:grid-cols-4">
          <StatTile icon={<CalendarCheck />} label="Overall attendance" value={overall === null ? '—' : formatPercent(overall)} />
          <StatTile icon={<ListChecks />} label="Classes attended" value={`${formatNumber(totalPresent)} / ${formatNumber(totalConducted)}`} />
          <StatTile icon={<BookOpenCheck />} label="Classes today" value={formatNumber(student.today.length)} />
          <StatTile icon={<Trophy />} label="Published results" value={formatNumber(student.results.length)} />
        </div>

        <div className="mt-6 grid gap-4 lg:grid-cols-2">
          <Card>
            <CardHeader>
              <CardTitle>Attendance by course</CardTitle>
            </CardHeader>
            <CardContent>
              {student.attendance.length === 0 ? (
                <EmptyState title="No attendance recorded yet" description="Attendance appears here once your classes begin." />
              ) : (
                <Table>
                  <TableHeader>
                    <TableRow>
                      <TableHead>Course</TableHead>
                      <TableHead className="text-right">Held</TableHead>
                      <TableHead className="text-right">Present</TableHead>
                      <TableHead className="text-right">%</TableHead>
                    </TableRow>
                  </TableHeader>
                  <TableBody>
                    {student.attendance.map((a) => (
                      <TableRow key={a.section_id}>
                        <TableCell>{a.course}</TableCell>
                        <TableCell className="text-right tabular-nums">{formatNumber(a.conducted)}</TableCell>
                        <TableCell className="text-right tabular-nums">{formatNumber(a.present)}</TableCell>
                        <TableCell className="text-right tabular-nums">{formatPercent(a.percentage)}</TableCell>
                      </TableRow>
                    ))}
                  </TableBody>
                </Table>
              )}
            </CardContent>
          </Card>

          <Card>
            <CardHeader>
              <CardTitle>Today&apos;s classes</CardTitle>
            </CardHeader>
            <CardContent>
              {student.today.length === 0 ? (
                <EmptyState title="No classes scheduled today" />
              ) : (
                <ul className="space-y-2">
                  {student.today.map((t, i) => (
                    <li key={`${t.course}-${i}`} className="flex items-center justify-between gap-3 rounded-md border border-border px-3 py-2.5 text-sm">
                      <span className="font-medium">{t.course}</span>
                      <span className="text-muted-foreground">
                        {formatTime(t.start)} – {formatTime(t.end)}
                        {t.room ? ` · ${t.room}` : ''}
                      </span>
                    </li>
                  ))}
                </ul>
              )}
            </CardContent>
          </Card>
        </div>

        <div className="mt-6">
          <Link href="/my-results" className={buttonVariants({ variant: 'outline' })}>
            View my results
          </Link>
        </div>
      </>
    );
  }

  const stats = await loadDashboardStats(supabase);
  const modules = readableModuleList(ctx);
  const canAdmission = canReadModule(ctx, 'ADMISSION');
  const canRegistration = canReadModule(ctx, 'REGISTRATION');
  const canAttendance = canReadModule(ctx, 'ATTENDANCE');
  const canResults = canReadModule(ctx, 'RESULT');
  const canFees = canReadModule(ctx, 'FEES');
  const canEnrolments = canReadModule(ctx, 'STUDENT');

  return (
    <>
      <PageHeader
        title={`Welcome, ${displayName(ctx.username)}`}
        description="An overview of what your role can see."
      />

      <div className="grid grid-cols-2 gap-3 sm:gap-4 lg:grid-cols-4">
        {canAdmission ? (
          <StatTile
            icon={<ClipboardList />}
            label="Applications"
            value={formatNumber(stats.applications.reduce((a, r) => a + r.n, 0))}
            hint={`${stats.applications.length} ${stats.applications.length === 1 ? 'status' : 'statuses'}`}
          />
        ) : null}
        {canRegistration ? (
          <StatTile
            icon={<GraduationCap />}
            label="Term registrations"
            value={formatNumber(stats.registrations.reduce((a, r) => a + r.n, 0))}
            hint={`${stats.registrations.length} ${stats.registrations.length === 1 ? 'status' : 'statuses'}`}
          />
        ) : null}
        {canFees ? (
          <StatTile
            icon={<CircleDollarSign />}
            label="Fee outstanding"
            value={formatMoney(stats.feeOutstanding?.balance ?? 0)}
            tone={(stats.feeOutstanding?.balance ?? 0) > 0 ? 'warning' : 'default'}
            hint={`${formatNumber(stats.feeOutstanding?.overdue_assessments ?? 0)} overdue`}
          />
        ) : null}
        <StatTile
          icon={<LayoutGrid />}
          label="Modules readable"
          value={formatNumber(modules.length)}
          hint={modules.slice(0, 3).map(humanise).join(', ') || 'none'}
        />
      </div>

      <div className="mt-6 grid gap-4 md:grid-cols-2 xl:grid-cols-4">
        {canAdmission ? <StatusBreakdown title="Admission applications" rows={stats.applications} /> : null}
        {canRegistration ? <StatusBreakdown title="Term registrations" rows={stats.registrations} /> : null}
        {canAttendance ? <StatusBreakdown title="Sessions (30 days)" rows={stats.sessions} /> : null}
        {canResults ? <StatusBreakdown title="Term results" rows={stats.termResults} /> : null}
      </div>

      {canFees || canEnrolments ? (
        <div className="mt-6 grid gap-4 lg:grid-cols-2">
          {canFees ? (
            <Card>
              <CardHeader>
                <CardTitle>Fee collection · last 6 months</CardTitle>
              </CardHeader>
              <CardContent>
                {stats.feeCollection.length === 0 ? (
                  <p className="text-sm text-muted-foreground">No collections visible to you.</p>
                ) : (
                  <CollectionChart rows={stats.feeCollection} />
                )}
              </CardContent>
            </Card>
          ) : null}

          {canEnrolments ? (
            <Card>
              <CardHeader>
                <CardTitle>Enrolments by programme</CardTitle>
              </CardHeader>
              <CardContent>
                {stats.enrolments.length === 0 ? (
                  <p className="text-sm text-muted-foreground">No enrolments visible to you.</p>
                ) : (
                  <Table>
                    <TableHeader>
                      <TableRow>
                        <TableHead>Programme</TableHead>
                        <TableHead>Status</TableHead>
                        <TableHead className="text-right">Students</TableHead>
                      </TableRow>
                    </TableHeader>
                    <TableBody>
                      {stats.enrolments.map((e) => (
                        <TableRow key={`${e.programme_id}-${e.enrolment_status}`}>
                          <TableCell>{e.label}</TableCell>
                          <TableCell>
                            <Badge variant={statusVariant(e.enrolment_status)}>{e.enrolment_status}</Badge>
                          </TableCell>
                          <TableCell className="text-right tabular-nums">{formatNumber(e.n)}</TableCell>
                        </TableRow>
                      ))}
                    </TableBody>
                  </Table>
                )}
              </CardContent>
            </Card>
          ) : null}
        </div>
      ) : null}
    </>
  );
}
