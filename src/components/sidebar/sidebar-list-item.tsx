import Link from "next/link";
import type { CarbonIconProps } from "@carbon/icons-react";

export interface SidebarListItemProps {
  icon?: React.ComponentType<CarbonIconProps>;
  label: string;
  href: string;
}

export default function SidebarListItem({
  icon: Icon,
  label,
  href,
}: SidebarListItemProps) {
  return (
    <li className="sidebar-list-item py-1">
      <Link
        href={href}
        target="_self"
        className="sidebar-list-item--anchor flex items-center gap-2 text-xs"
      >
        {Icon ? <Icon /> : null}
        <span className={"text-gray-400"}>{label}</span>
      </Link>
    </li>
  );
}
