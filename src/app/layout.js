import { Inter } from 'next/font/google'
import './globals.css'
import ClientProviders from '@/components/ClientProviders'

const inter = Inter({ subsets: ['latin'] })

const siteUrl = process.env.NEXT_PUBLIC_SITE_URL || 'https://doubt-fixer.vercel.app'

export const metadata = {
  metadataBase: new URL(siteUrl),
  title: 'Doubt Fixer - Home Tuition Bureau',
  description: 'Quality home tuition services for students from Class 1 to 8. Book free demo class today!',
  applicationName: 'Doubt Fixer',
  openGraph: {
    title: 'Doubt Fixer - Home Tuition Bureau',
    description: 'Quality home tuition services for students from Class 1 to 8. Book free demo class today!',
    url: siteUrl,
    siteName: 'Doubt Fixer',
    images: [
      {
        url: '/logo.png',
        width: 1024,
        height: 1024,
        alt: 'Doubt Fixer - Home Tuition Bureau Logo',
      },
    ],
    locale: 'en_IN',
    type: 'website',
  },
}

const websiteJsonLd = {
  '@context': 'https://schema.org',
  '@type': 'WebSite',
  name: 'Doubt Fixer',
  alternateName: ['Doubt Fixer Home Tuition Bureau', 'DoubtFixer'],
  url: `${siteUrl}/`,
}

export default function RootLayout({ children }) {
  return (
    <html lang="en" data-scroll-behavior="smooth">
      <body className={inter.className}>
        <script
          type="application/ld+json"
          dangerouslySetInnerHTML={{ __html: JSON.stringify(websiteJsonLd) }}
        />
        <ClientProviders>{children}</ClientProviders>
      </body>
    </html>
  )
}
