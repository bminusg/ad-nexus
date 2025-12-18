'use client'

import { useEffect, useState } from 'react'
import { supabase } from "@/lib/supabase/client"

import SidebarListItem, {
  SidebarListItemProps,
} from "@/components/sidebar/sidebar-list-item";

import {
  Dashboard,
  IbmLpa,
  CloudUpload,
  Bullhorn,
  Events,
  Layers,
  ChartPie,
  PaintBrush,
  DocumentBlank,
  Rss,
  Plug,
  Portfolio,
  Store,
} from "@carbon/icons-react";

export const AppSidebar = () => {
  const [user, setUser] = useState<any>(null)

  useEffect(() => {
    supabase.auth.getUser().then(({ data }) => setUser(data.user))

    const { data: listener } = supabase.auth.onAuthStateChange((_event, session) => {
      setUser(session?.user ?? null)
    })

    return () => {
      listener.subscription.unsubscribe()
    }

  }, [])


  if (!user) return null

  const userListItems: SidebarListItemProps[] = [
    {
      icon: Dashboard,
      label: "Dashboard",
      href: "/dashboard",
    },
    {
      icon: IbmLpa,
      label: "Tasks",
      href: "/tasks",
    },
    {
      icon: CloudUpload,
      label: "Uploads",
      href: "/uploads",
    },
  ];

  const campaignListItems: SidebarListItemProps[] = [
    {
      icon: Bullhorn,
      label: "Campaigns",
      href: "/campaigns",
    },
    {
      icon: Events,
      label: "Target-Groups",
      href: "/target-groups",
    },
    {
      icon: Layers,
      label: "Line-Items",
      href: "/line-items",
    },
    {
      icon: ChartPie,
      label: "Reports",
      href: "/reports",
    },
  ];

  const creativeListItems: SidebarListItemProps[] = [
    {
      icon: PaintBrush,
      label: "Creatives",
      href: "/creatives",
    },
    {
      icon: DocumentBlank,
      label: "Templates",
      href: "/templates",
    },
    {
      icon: Rss,
      label: "Feeds",
      href: "/feeds",
    },
  ];

  const agencyListItems: SidebarListItemProps[] = [
    {
      icon: Portfolio,
      label: "Agency",
      href: "/agency",
    },
    {
      icon: Plug,
      label: "Integrations",
      href: "/integrations",
    },
    {
      icon: Store,
      label: "Brands",
      href: "/brands",
    },
  ];

  return (
          <aside className="sidebar px-4 py-6 mt-4">
            <nav className="sidebar-nav">
              <ul className="sidebar-list mb-2">
                {userListItems.map((item, index) => (
                  <SidebarListItem key={item.href + index.toString()} {...item} />
                ))}
              </ul>
              <ul className="sidebar-list mb-2">
                {campaignListItems.map((item, index) => (
                  <SidebarListItem key={item.href + index.toString()} {...item} />
                ))}
              </ul>
              <ul className="sidebar-list mb-2">
                {creativeListItems.map((item, index) => (
                  <SidebarListItem key={item.href + index.toString()} {...item} />
                ))}
              </ul>
              <ul className="sidebar-list">
                {agencyListItems.map((item, index) => (
                  <SidebarListItem key={item.href + index.toString()} {...item} />
                ))}
              </ul>
            </nav>
          </aside>
        );
};
