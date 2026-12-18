/**
 * The SIMS crest: a shield in brass carrying an open book. Drawn inline so it
 * needs no asset and takes its colours from the theme.
 */
export function Crest({ className }: { className?: string }) {
  return (
    <svg viewBox="0 0 40 40" className={className} aria-hidden focusable="false">
      <path d="M20 2.5 34.5 7v12.2c0 8.6-5.9 15.4-14.5 18.3C11.4 34.6 5.5 27.8 5.5 19.2V7L20 2.5Z" fill="var(--color-brass)" />
      <path d="M20 5.4 31.8 9v10.2c0 7.2-4.8 12.9-11.8 15.5C13 32.1 8.2 26.4 8.2 19.2V9L20 5.4Z" fill="var(--color-sidebar)" />
      <path d="M12.5 15.2c2.9-.4 5.4.2 7.5 1.8v10.4c-2.1-1.4-4.6-2-7.5-1.7V15.2Z" fill="var(--color-brass)" />
      <path d="M27.5 15.2c-2.9-.4-5.4.2-7.5 1.8v10.4c2.1-1.4 4.6-2 7.5-1.7V15.2Z" fill="var(--color-brass)" opacity=".72" />
      <path d="M20 9.8l1.1 2.2 2.4.3-1.75 1.7.42 2.4L20 15.3l-2.17 1.1.42-2.4-1.75-1.7 2.4-.3L20 9.8Z" fill="var(--color-brass)" />
    </svg>
  );
}
