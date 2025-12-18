import { Suspense } from 'react'
import PageHeader from "@/components/page-header";
import { columns, Payment } from "./columns"
import { DataTable } from "./data-table"
import {getCampaignList} from "@/lib/supabase/client";

export default async function CampaignsPage() {
    const { data, error } = await getCampaignList();

    console.log(data);

  return (
    <>
      <PageHeader
        title="Campaigns"
        description="Lorem ipsum dolor sit amet, consectetur adipiscing elit."
      />
      <section className={`section--content`}>
          <Suspense fallback={<div>Loading...</div>}>
              <div className="container mx-auto py-10">
                  <DataTable columns={columns} data={data} />
              </div>
          </Suspense>
      </section>
    </>
  );
}
