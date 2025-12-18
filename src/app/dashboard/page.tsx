import PageHeader from "@/components/page-header";

export default function DashboardPage() {
  return (
    <>
      <PageHeader
        title="Dashboard"
        description="Welcome to the Ad Nexus dashboard."
      />
      <section className={`section--content`}></section>
    </>
  );
}
