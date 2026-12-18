import * as React from 'react';
import { cn } from '@/lib/utils';

/** Consistent page heading: title, optional description, optional actions. */
export function PageHeader({
  title,
  description,
  actions,
  className,
}: {
  title: string;
  description?: string;
  actions?: React.ReactNode;
  className?: string;
}) {
  return (
    <div className={cn('mb-6 flex flex-wrap sm:mb-7 items-end justify-between gap-x-6 gap-y-3', className)}>
      <div className="min-w-0 max-w-3xl">
        <h1 className="font-serif text-[1.5rem] sm:text-[1.75rem] font-semibold leading-tight tracking-[-0.01em] text-foreground">{title}</h1>
        {description && <p className="mt-1.5 text-[15px] leading-relaxed text-muted-foreground">{description}</p>}
      </div>
      {actions && <div className="flex flex-wrap items-center gap-2">{actions}</div>}
    </div>
  );
}

/** A labelled statistic tile used on the dashboard and module landing pages. */
export function StatTile({
  label,
  value,
  hint,
  tone = 'default',
  icon,
}: {
  label: string;
  value: React.ReactNode;
  hint?: string;
  tone?: 'default' | 'success' | 'warning' | 'destructive';
  icon?: React.ReactNode;
}) {
  const toneClass = {
    default: 'text-foreground',
    success: 'text-success',
    warning: 'text-warning',
    destructive: 'text-danger',
  }[tone];
  return (
    <div className="min-w-0 rounded-lg border border-border bg-card px-4 py-3.5 shadow-xs sm:px-5 sm:py-4">
      <div className="flex items-center justify-between gap-3">
        <div className="truncate text-[13px] font-medium text-muted-foreground">{label}</div>
        {icon ? (
          <span className="hidden h-7 w-7 shrink-0 items-center sm:inline-flex justify-center rounded-md bg-primary-soft text-primary [&_svg]:h-3.5 [&_svg]:w-3.5" aria-hidden>
            {icon}
          </span>
        ) : null}
      </div>
      <div className={cn('mt-2 break-words font-serif text-[1.5rem] font-semibold leading-none sm:text-[1.9rem] tabular-nums tracking-tight', toneClass)}>{value}</div>
      {hint && <div className="mt-2 truncate text-xs text-muted-foreground">{hint}</div>}
    </div>
  );
}
