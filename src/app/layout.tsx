import type { Metadata, Viewport } from 'next';
// The fonts are bundled from npm rather than fetched from Google at build
// time, so the app builds and runs on a machine without internet access.
import '@fontsource-variable/public-sans';
import '@fontsource-variable/source-serif-4';
import './globals.css';

export const metadata: Metadata = {
  title: { default: 'SIMS · Campus ERP', template: '%s · SIMS' },
  description: 'Student Information Management System',
};

export const viewport: Viewport = {
  themeColor: '#12342c',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body className="min-h-screen bg-background font-sans text-foreground antialiased">{children}</body>
    </html>
  );
}
