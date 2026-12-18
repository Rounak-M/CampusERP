'use client';

import { Bell, ChevronRight, LogOut, Menu, Search, UserRound, X } from 'lucide-react';
import { Crest } from '@/components/crest';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import { useEffect, useRef, useState } from 'react';
import { Button } from '@/components/ui/button';
import { CommandPalette } from '@/components/command-palette';
import { ICONS } from '@/components/nav-icons';
import { NAV_PARENTS, type NavGroup, type NavItem } from '@/lib/nav';
import { displayName } from '@/lib/format';
import { cn } from '@/lib/utils';

// The icon of every address, re-exported from its own module so the shell and
// the palette can both use it without importing each other. The unit test has
// always found it here.
export { ICONS } from '@/components/nav-icons';

/**
 * The nav item the current address belongs to.
 *
 * The deepest match wins: `/staff-profile/publication` belongs to the
 * sub-module, not to `/staff-profile`, and `/admin/users/new` belongs to the
 * new-user page, not to `/admin/users`.
 */
function activeItem(pathname: string, groups: NavGroup[]): NavItem | undefined {
  return groups
    .flatMap((g) => [...g.items, ...(g.children ?? [])])
    .filter((i) => pathname === i.href || pathname.startsWith(i.href + '/'))
    .sort((a, b) => b.href.length - a.href.length)[0];
}

function Breadcrumbs({ groups }: { groups: NavGroup[] }) {
  const pathname = usePathname();
  const items = groups.flatMap((g) => [...g.items, ...(g.children ?? [])]);
  // The deepest match wins, so a sub-module gets its own crumb rather than
  // its parent's.
  let current = activeItem(pathname, groups);
  if (!current) {
    // breadcrumb-only fallback for routes without their own nav item (e.g. /admin/mfa-policy)
    const parent = NAV_PARENTS[pathname] ??
      Object.keys(NAV_PARENTS)
        .filter((k) => pathname.startsWith(k + '/'))
        .sort((a, b) => b.length - a.length)[0];
    if (parent) current = items.find((i) => i.href === parent);
  }
  const detail = current && pathname !== current.href;
  return (
    <nav aria-label="Breadcrumb" className="flex min-w-0 items-center gap-1.5 text-sm text-muted-foreground">
      <Link href="/dashboard" className="hidden shrink-0 hover:text-foreground sm:inline">SIMS</Link>
      {current && (
        <>
          <ChevronRight className="hidden h-3.5 w-3.5 shrink-0 text-border-strong sm:block" aria-hidden />
          {detail ? (
            <Link href={current.href} className="truncate hover:text-foreground">
              {current.label}
            </Link>
          ) : (
            <span aria-current="page" className="truncate font-medium text-foreground">
              {current.label}
            </span>
          )}
        </>
      )}
      {detail && (
        <>
          <ChevronRight className="h-3.5 w-3.5 shrink-0 text-border-strong" aria-hidden />
          <span aria-current="page" className="shrink-0 font-medium text-foreground">
            Details
          </span>
        </>
      )}
    </nav>
  );
}

/**
 * Every group, every link, drawn straight from `NAV_GROUPS` - nothing is
 * collapsed away. The same list serves the desktop sidebar and the mobile
 * drawer; `onNavigate` lets an overlay hosting it close once a link is
 * followed.
 */
function SidebarNav({
  groups,
  current,
  onNavigate,
}: {
  groups: NavGroup[];
  current?: string;
  onNavigate?: () => void;
}) {
  const active = (href: string) => href === current;
  return (
    <>
      {groups.map((group) => (
        <div key={group.id} className="pt-4 first:pt-1">
          <div className="truncate px-3 pb-1.5 text-[11.5px] font-medium text-sidebar-muted" title={group.label}>{group.label}</div>
          <div className="space-y-px">
            {group.items.map((item) => {
              const Icon = ICONS[item.href] ?? UserRound;
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  onClick={onNavigate}
                  aria-current={active(item.href) ? 'page' : undefined}
                  className={cn(
                    'group relative flex items-center gap-3 rounded-md px-3 py-[7px] text-[13.5px] text-sidebar-foreground transition-colors hover:bg-sidebar-hover hover:text-white',
                    active(item.href) && 'bg-sidebar-active font-medium text-white',
                  )}
                >
                  {active(item.href) ? <span aria-hidden className="absolute inset-y-1.5 -left-3 w-[3px] rounded-r-full bg-brass" /> : null}
                  <Icon className={cn('h-4 w-4 shrink-0 text-sidebar-muted group-hover:text-sidebar-foreground', active(item.href) && 'text-brass group-hover:text-brass')} aria-hidden />
                  <span className="truncate">{item.label}</span>
                </Link>
              );
            })}
            {group.children?.map((item) => {
              const Icon = ICONS[item.href] ?? UserRound;
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  onClick={onNavigate}
                  aria-current={active(item.href) ? 'page' : undefined}
                  className={cn(
                    'group relative ml-[1.15rem] flex items-center gap-2.5 rounded-md border-l border-sidebar-border py-1.5 pl-3.5 pr-3 text-[12.5px] text-sidebar-foreground/85 transition-colors hover:bg-sidebar-hover hover:text-white',
                    active(item.href) && 'border-brass bg-sidebar-active font-medium text-white',
                  )}
                >
                  <Icon className={cn('h-3.5 w-3.5 shrink-0 text-sidebar-muted', active(item.href) && 'text-brass')} aria-hidden />
                  <span className="truncate">{item.label}</span>
                </Link>
              );
            })}
          </div>
        </div>
      ))}
    </>
  );
}

/** The wordmark at the top of the sidebar. */
function Brand() {
  return (
    <Link href="/dashboard" className="flex items-center gap-3 px-6 pb-4 pt-5">
      <Crest className="h-9 w-9 shrink-0" />
      <span className="leading-tight">
        <span className="block font-serif text-[1.2rem] font-semibold tracking-tight text-white">SIMS</span>
        <span className="block text-[11.5px] text-sidebar-muted">Campus ERP</span>
      </span>
    </Link>
  );
}

/**
 * The frame every signed-in screen is drawn in.
 *
 * The sidebar is the full list from `NAV_GROUPS` - every group header and
 * every link, visible at once. The command palette (Ctrl-K, or the Search box
 * in the header) is the fast path when you already know where you are going.
 * On a phone the same full list lives behind one menu button instead of a
 * row of sixty chips.
 */
export function AppShell({
  groups,
  user,
  notificationCount = 0,
  children,
}: {
  groups: NavGroup[];
  user: { name: string; role: string };
  notificationCount?: number;
  children: React.ReactNode;
}) {
  const pathname = usePathname();
  const current = activeItem(pathname, groups)?.href;

  const [paletteOpen, setPaletteOpen] = useState(false);
  const [drawerOpen, setDrawerOpen] = useState(false);
  const shortcutKeyRef = useRef<HTMLElement>(null);

  // Both overlays close from their own controls rather than from a route
  // effect: the palette closes when it takes you somewhere, the drawer when a
  // link inside it is followed (`onNavigate`), and Escape closes either.

  // Ctrl-K / Cmd-K opens the palette from anywhere, including mid-typing.
  // Escape closes the drawer (the palette listens for its own).
  useEffect(() => {
    function onKeyDown(event: KeyboardEvent) {
      if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === 'k') {
        event.preventDefault();
        setPaletteOpen((open) => !open);
      } else if (event.key === 'Escape') {
        setDrawerOpen(false);
      }
    }
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  }, []);

  // The shortcut label follows the platform: "⌘ K" on a Mac, "Ctrl K"
  // elsewhere. It is written straight into the DOM instead of into state, so
  // the server's first paint ("Ctrl K") and the client's agree everywhere.
  useEffect(() => {
    if (/Mac|iPhone|iPad/.test(window.navigator.platform) && shortcutKeyRef.current) {
      shortcutKeyRef.current.textContent = '⌘ K';
    }
  }, []);

  // An open drawer covers the page, so the page behind it stops scrolling.
  useEffect(() => {
    if (!drawerOpen) return;
    const previous = document.body.style.overflow;
    document.body.style.overflow = 'hidden';
    return () => {
      document.body.style.overflow = previous;
    };
  }, [drawerOpen]);

  const initials = displayName(user.name)
    .split(/\s+/)
    .filter(Boolean)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase())
    .join('') || 'U';

  return (
    <div className="min-h-screen md:flex">
      <aside
        className="sticky top-0 hidden h-screen w-[17rem] shrink-0 flex-col bg-sidebar text-sidebar-foreground md:flex"
        aria-label="Primary"
      >
        <Brand />
        <nav className="sidebar-scroll flex-1 overflow-y-auto px-3 pb-6">
          <SidebarNav groups={groups} current={current} />
        </nav>
        <div className="border-t border-sidebar-border px-4 py-3">
          <Link href="/settings" className="flex items-center gap-3 rounded-md p-1.5 hover:bg-sidebar-hover">
            <span className="inline-flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-brass text-xs font-semibold text-sidebar" aria-hidden>
              {initials}
            </span>
            <span className="min-w-0 leading-tight">
              <span className="block truncate text-[13px] font-medium text-white">{user.name}</span>
              <span className="block truncate text-xs text-sidebar-muted">{user.role}</span>
            </span>
          </Link>
        </div>
      </aside>

      <div className="flex min-w-0 flex-1 flex-col">
        <header className="sticky top-0 z-30 flex h-14 items-center justify-between gap-3 border-b border-border bg-background/85 px-4 backdrop-blur-md md:px-8">
          <div className="flex min-w-0 items-center gap-2">
            <button
              type="button"
              onClick={() => setDrawerOpen(true)}
              aria-label="Open navigation menu"
              className="inline-flex h-9 w-9 shrink-0 items-center justify-center rounded-md text-foreground hover:bg-muted md:hidden"
            >
              <Menu className="h-[18px] w-[18px]" aria-hidden />
            </button>
            <Breadcrumbs groups={groups} />
          </div>
          <div className="flex shrink-0 items-center gap-1.5 sm:gap-2">
            <button
              type="button"
              onClick={() => setPaletteOpen(true)}
              aria-label="Search or jump to a page"
              className="flex h-9 items-center gap-2 rounded-md border border-input bg-card px-2.5 text-sm text-muted-foreground shadow-xs transition-colors hover:border-border-strong hover:text-foreground sm:w-56 lg:w-64"
            >
              <Search className="h-4 w-4 shrink-0" aria-hidden />
              <span className="hidden truncate sm:inline">Search or jump to…</span>
              <kbd
                ref={shortcutKeyRef}
                className="ml-auto hidden shrink-0 rounded border border-border bg-muted px-1.5 font-sans text-[11px] font-medium sm:inline"
              >
                Ctrl K
              </kbd>
            </button>

            <Link
              href="/notifications"
              className="relative inline-flex h-9 w-9 items-center justify-center rounded-md text-muted-foreground transition-colors hover:bg-muted hover:text-foreground"
              aria-label={notificationCount > 0 ? `Notifications, ${notificationCount} new` : 'Notifications'}
            >
              <Bell className="h-[18px] w-[18px]" aria-hidden />
              {notificationCount > 0 && <span aria-hidden className="absolute right-0.5 top-0.5 min-w-[1.1rem] rounded-full bg-brass px-1 text-center text-[10.5px] font-semibold leading-[1.1rem] text-white ring-2 ring-background">{notificationCount > 99 ? '99+' : notificationCount}</span>}
            </Link>
            <span className="mx-1 hidden h-6 w-px bg-border sm:block" aria-hidden />
            <form action="/auth/signout" method="post">
              <Button type="submit" variant="ghost" aria-label="Sign out" className="px-2.5 text-muted-foreground hover:text-foreground">
                <LogOut className="h-4 w-4" aria-hidden />
                <span className="hidden sm:inline">Sign out</span>
              </Button>
            </form>
          </div>
        </header>

        <main className="mx-auto w-full max-w-[1400px] flex-1 px-4 py-6 md:px-8 md:py-8">{children}</main>
      </div>

      {/* The same full list, behind one button, instead of a row of chips. */}
      {drawerOpen ? (
        <div className="fixed inset-0 z-40 md:hidden">
          <div className="absolute inset-0 animate-overlay-in bg-sidebar/50 backdrop-blur-[2px]" onClick={() => setDrawerOpen(false)} />
          <div
            role="dialog"
            aria-modal="true"
            aria-label="Navigation"
            className="absolute inset-y-0 left-0 flex w-72 max-w-[85vw] animate-drawer-in flex-col bg-sidebar text-sidebar-foreground shadow-lg"
          >
            <div className="flex items-center justify-between pr-3">
              <Brand />
              <button
                type="button"
                onClick={() => setDrawerOpen(false)}
                aria-label="Close navigation menu"
                className="inline-flex h-9 w-9 items-center justify-center rounded-md text-sidebar-foreground hover:bg-sidebar-hover"
              >
                <X className="h-4 w-4" aria-hidden />
              </button>
            </div>
            <nav aria-label="Primary mobile" className="sidebar-scroll flex-1 overflow-y-auto px-3 pb-6">
              <SidebarNav groups={groups} current={current} onNavigate={() => setDrawerOpen(false)} />
            </nav>
            <div className="border-t border-sidebar-border px-5 py-3 text-xs">
              <div className="truncate font-medium text-white">{user.name}</div>
              <div className="truncate text-sidebar-muted">{user.role}</div>
            </div>
          </div>
        </div>
      ) : null}

      {/* Mounted only while open, so every opening starts with an empty box. */}
      {paletteOpen ? <CommandPalette groups={groups} onClose={() => setPaletteOpen(false)} /> : null}
    </div>
  );
}
