import { AppBreadcrumb } from "@/components/app-breadcrumb";

interface PageHeaderProps {
  title: string;
  description?: string;
}

export default function PageHeader({ title, description }: PageHeaderProps) {
  return (
    <header className={"page-header"}>
      <AppBreadcrumb />
      <section>
        <h1 className="text-3xl font-extrabold mb-2 ">{title}</h1>
        {description ? (
          <p className="text-gray-500 text-sm">{description}</p>
        ) : null}
      </section>
    </header>
  );
}
