import type { ReactNode } from 'react';

export const metadata = {
  title: 'Hungry Red API Server',
  description: 'Next.js REST API serving Flutter mobile app and React Admin',
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="en">
      <body style={{ fontFamily: 'system-ui, sans-serif', margin: 0 }}>
        {children}
      </body>
    </html>
  );
}
