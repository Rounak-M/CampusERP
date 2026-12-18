import * as React from 'react';
import { cn } from '@/lib/utils';

/** A centred message for whole-page states: not found, no access, failure. */
export function StatusScreen({
  code,
  title,
  children,
  actions,
  fullHeight = false,
}: {
  code?: string;
  title: string;
  children?: React.ReactNode;
  actions?: React.ReactNode;
  fullHeight?: boolean;
}) {
  return (
    <div className={cn('flex items-center justify-center p-6', fullHeight ? 'min-h-screen' : 'min-h-[60vh]')}>
      <div className="w-full max-w-md text-center">
        {code ? <div className="font-serif text-6xl font-semibold tracking-tight text-brass">{code}</div> : null}
        <h1 className="mt-3 font-serif text-2xl font-semibold tracking-tight">{title}</h1>
        {children ? <div className="mt-3 text-[15px] leading-relaxed text-muted-foreground">{children}</div> : null}
        {actions ? <div className="mt-7 flex flex-wrap justify-center gap-2">{actions}</div> : null}
      </div>
    </div>
  );
}
