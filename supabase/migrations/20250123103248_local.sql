create table "public"."industries" (
    "id" uuid not null default gen_random_uuid(),
    "title" text not null,
    "icon" text,
    "is_public" boolean not null default false,
    "agency_id" uuid
);


alter table "public"."industries" enable row level security;

alter table "public"."brands" add column "industry_id" uuid;

CREATE UNIQUE INDEX industries_pkey ON public.industries USING btree (id);

alter table "public"."industries" add constraint "industries_pkey" PRIMARY KEY using index "industries_pkey";

alter table "public"."brands" add constraint "brands_industry_id_fkey" FOREIGN KEY (industry_id) REFERENCES industries(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."brands" validate constraint "brands_industry_id_fkey";

alter table "public"."industries" add constraint "industries_agency_id_fkey" FOREIGN KEY (agency_id) REFERENCES agencies(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."industries" validate constraint "industries_agency_id_fkey";

grant delete on table "public"."industries" to "anon";

grant insert on table "public"."industries" to "anon";

grant references on table "public"."industries" to "anon";

grant select on table "public"."industries" to "anon";

grant trigger on table "public"."industries" to "anon";

grant truncate on table "public"."industries" to "anon";

grant update on table "public"."industries" to "anon";

grant delete on table "public"."industries" to "authenticated";

grant insert on table "public"."industries" to "authenticated";

grant references on table "public"."industries" to "authenticated";

grant select on table "public"."industries" to "authenticated";

grant trigger on table "public"."industries" to "authenticated";

grant truncate on table "public"."industries" to "authenticated";

grant update on table "public"."industries" to "authenticated";

grant delete on table "public"."industries" to "service_role";

grant insert on table "public"."industries" to "service_role";

grant references on table "public"."industries" to "service_role";

grant select on table "public"."industries" to "service_role";

grant trigger on table "public"."industries" to "service_role";

grant truncate on table "public"."industries" to "service_role";

grant update on table "public"."industries" to "service_role";

create policy "Enable read access for public"
on "public"."brands"
as permissive
for select
to public
using ((is_public = true));



