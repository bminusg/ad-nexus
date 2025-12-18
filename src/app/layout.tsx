import type { Metadata } from "next";
import { useSupabaseServer } from "@/lib/supabase/server";
import { Geist, Geist_Mono } from "next/font/google";
import { AppSidebar } from "@/components/app-sidebar";
import { Toaster } from "@/components/ui/sonner"
import "@/app/globals.css";

const geistSans = Geist({
  variable: "--font-geist-sans",
  subsets: ["latin"],
});

const geistMono = Geist_Mono({
  variable: "--font-geist-mono",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  title: "Ad Nexus",
  description: "A connective campaign management platform for agencies.",
};

export default async function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <body
        className={`${geistSans.variable} ${geistMono.variable} antialiased flex h-screen bg-gray-50 dark:bg-gray-900 font-sans`}
      >
        <AppSidebar />
        <main className="flex-1 overflow-auto p-6">{children}</main>
        <Toaster />
      </body>
    </html>
  );
}
