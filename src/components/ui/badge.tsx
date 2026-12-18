import * as React from 'react';
import { cva, type VariantProps } from 'class-variance-authority';
import { cn } from '@/lib/utils';

const badgeVariants = cva(
  'inline-flex items-center gap-1 whitespace-nowrap rounded-full border px-2 py-0.5 text-xs font-medium leading-4',
  {
    variants: {
      variant: {
        default: 'border-transparent bg-primary-soft text-primary',
        secondary: 'border-transparent bg-secondary text-secondary-foreground',
        outline: 'border-border-strong bg-card text-foreground',
        success: 'border-success-border bg-success-soft text-success',
        warning: 'border-warning-border bg-warning-soft text-warning',
        destructive: 'border-danger-border bg-danger-soft text-danger',
        info: 'border-info-border bg-info-soft text-info',
        muted: 'border-border bg-muted text-muted-foreground',
      },
    },
    defaultVariants: { variant: 'default' },
  },
);

export type BadgeProps = React.HTMLAttributes<HTMLSpanElement> & VariantProps<typeof badgeVariants>;

const SUCCESS = ['PASS', 'PASSED', 'ACTIVE', 'APPROVED', 'PUBLISHED', 'PAID', 'VERIFIED', 'COMPLETED', 'CONDUCTED', 'SUCCESS', 'ISSUED', 'REGISTERED', 'ADMITTED', 'ENROLLED', 'PRESENT', 'CLOSED_RESOLVED', 'RESOLVED', 'DELIVERED', 'CONFIRMED', 'ACCEPTED', 'GRANTED'];
const DANGER = ['FAIL', 'FAILED', 'REJECTED', 'CANCELLED', 'CANCELED', 'OVERDUE', 'ABSENT', 'DENIED', 'BLOCKED', 'REVOKED', 'SUSPENDED', 'WITHDRAWN', 'EXPIRED', 'LOCKED', 'DETAINED'];
const WARNING = ['PENDING', 'DRAFT', 'SUBMITTED', 'PARTIALLY_PAID', 'IN_PROGRESS', 'PLANNED', 'OPEN', 'REGISTRATION_OPEN', 'LATE', 'ON_HOLD', 'ESCALATED', 'REOPENED', 'PROVISIONAL'];
const INFO = ['SCHEDULED', 'UNDER_REVIEW', 'INCOMPLETE', 'ASSIGNED', 'ACKNOWLEDGED', 'IN_REVIEW', 'SHORTLISTED', 'ON_LEAVE'];
const KNOWN = new Set([...SUCCESS, ...DANGER, ...WARNING, ...INFO, 'INACTIVE', 'CLOSED', 'ARCHIVED', 'NEW']);

/**
 * A database status code as people read it: `UNDER_REVIEW` becomes
 * "Under review". Other text - names, codes such as `IAM` - is left alone.
 */
export function statusLabel(value: string): string {
  if (!/^[A-Z][A-Z0-9_]*$/.test(value) || !(KNOWN.has(value) || value.includes('_'))) return value;
  const words = value.replace(/_+/g, ' ').toLowerCase();
  return words.charAt(0).toUpperCase() + words.slice(1);
}

export function Badge({ className, variant, children, ...props }: BadgeProps) {
  return (
    <span className={cn(badgeVariants({ variant }), className)} {...props}>
      {typeof children === 'string' ? statusLabel(children) : children}
    </span>
  );
}

/**
 * Map a workflow status string to a badge colour.
 *
 * Statuses come straight from the database's enumerations, so the mapping is
 * deliberately generic: anything unknown falls back to `muted`.
 */
export function statusVariant(status: string | null | undefined): BadgeProps['variant'] {
  if (!status) return 'muted';
  const s = status.toUpperCase();
  if (SUCCESS.includes(s)) return 'success';
  if (DANGER.includes(s)) return 'destructive';
  if (WARNING.includes(s)) return 'warning';
  if (INFO.includes(s)) return 'info';
  return 'muted';
}

export { badgeVariants };
