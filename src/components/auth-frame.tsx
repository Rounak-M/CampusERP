import * as React from 'react';
import { Crest } from '@/components/crest';

/**
 * The frame of the signed-out pages: the college panel on the left (wide
 * screens only), the form on the right.
 */
export function AuthFrame({ children }: { children: React.ReactNode }) {
  return (
    <div className="grid min-h-screen lg:grid-cols-[minmax(0,1.05fr)_minmax(0,1fr)]">
      <aside className="relative hidden overflow-hidden bg-sidebar text-sidebar-foreground lg:flex lg:flex-col lg:justify-between lg:p-12">
        <div aria-hidden className="pointer-events-none absolute -right-28 -top-28 h-[26rem] w-[26rem] rounded-full border border-sidebar-border" />
        <div aria-hidden className="pointer-events-none absolute -right-10 -top-10 h-[16rem] w-[16rem] rounded-full border border-sidebar-border" />

        <div className="flex items-center gap-3">
          <Crest className="h-10 w-10" />
          <div className="leading-tight">
            <div className="font-serif text-xl font-semibold text-white">SIMS</div>
            <div className="text-xs text-sidebar-muted">Campus ERP</div>
          </div>
        </div>

        <div className="relative max-w-md">
          <p className="font-serif text-[2.4rem] font-medium leading-[1.15] tracking-[-0.01em] text-white">
            One record for the whole campus.
          </p>
          <p className="mt-5 text-[15px] leading-relaxed text-sidebar-foreground/85">
            Admissions, registration, timetables, attendance, results, fees and staff records, kept in one place and shown
            to each person according to their role.
          </p>
        </div>

        <p className="text-xs text-sidebar-muted">Student Information Management System</p>
      </aside>

      <main className="flex items-center justify-center px-6 py-12 sm:px-10">
        <div className="w-full max-w-[22rem]">{children}</div>
      </main>
    </div>
  );
}

/** The wordmark shown above the form on every signed-out page. */
export function AuthMark() {
  return <Crest className="mb-8 h-11 w-11 lg:hidden" />;
}
