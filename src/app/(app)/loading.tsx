/**
 * The page skeleton shown while a screen's data loads.
 *
 * The status text stays: the end-to-end helper waits for `Loading…` to be
 * replaced by real content.
 */
export default function Loading() {
  return (
    <div role="status" aria-live="polite" aria-busy="true">
      <span className="sr-only">Loading…</span>
      <div className="animate-pulse space-y-7" aria-hidden>
        <div className="space-y-3">
          <div className="h-7 w-64 rounded-md bg-border/80" />
          <div className="h-4 w-96 max-w-full rounded bg-border/60" />
        </div>
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
          {[0, 1, 2, 3].map((i) => (
            <div key={i} className="h-[6.5rem] rounded-lg border border-border bg-card" />
          ))}
        </div>
        <div className="h-72 rounded-lg border border-border bg-card" />
      </div>
    </div>
  );
}
