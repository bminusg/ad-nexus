create type "public"."ad_format_types" as enum ('Rich Media', 'Video', 'Native', 'Paid Search', 'Display', 'High Impact', 'Social Media', 'Email');

create type "public"."resources" as enum ('campaigns', 'reportings', 'creatives', 'tasks', 'agencies', 'publishers');

create type "public"."states" as enum ('OPEN', 'READY', 'PRODUCTION', 'REVIEW', 'APPROVED');

create type "public"."targets" as enum ('bb', 'sitebar-left', 'mrec', 'sb', 'hpa', 'bboost', 'sitebar', 'hia');

create type "public"."unitTypes" as enum ('px', '%');

create table "public"."agencies" (
    "id" uuid not null default gen_random_uuid(),
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "title" text,
    "domain" text,
    "description" text
);


alter table "public"."agencies" enable row level security;

create table "public"."brands" (
    "id" uuid not null default gen_random_uuid(),
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "title" text,
    "domain" text,
    "is_public" boolean default false,
    "agency_id" uuid
);


alter table "public"."brands" enable row level security;

create table "public"."campaigns" (
    "id" uuid not null default gen_random_uuid(),
    "title" character varying not null,
    "slug" character varying not null,
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "updated_at" timestamp with time zone default (now() AT TIME ZONE 'utc'::text),
    "agency_id" uuid,
    "brand_id" uuid
);


alter table "public"."campaigns" enable row level security;


create table "public"."creatives" (
    "id" uuid not null default gen_random_uuid(),
    "slug" character varying not null,
    "format_id" uuid,
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "updated_at" timestamp with time zone default (now() AT TIME ZONE 'utc'::text),
    "agency_id" uuid,
    "campaign_id" uuid,
    "state" states default 'OPEN'::states
);


alter table "public"."creatives" enable row level security;

create table "public"."formats" (
    "id" uuid not null default gen_random_uuid(),
    "title" character varying not null default ''::character varying,
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "updated_at" timestamp with time zone default (now() AT TIME ZONE 'utc'::text),
    "publisher_id" uuid,
    "slug" targets,
    "agency_id" uuid,
    "size_id" uuid,
    "type" ad_format_types
);


alter table "public"."formats" enable row level security;

create table "public"."permissions" (
    "id" uuid not null default gen_random_uuid(),
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "can_create" boolean default false,
    "can_read" boolean default false,
    "can_update" boolean default false,
    "can_delete" boolean default false,
    "description" text,
    "resource" resources,
    "resource_id" uuid
);


alter table "public"."permissions" enable row level security;

create table "public"."profiles" (
    "id" uuid not null default gen_random_uuid(),
    "updated_at" timestamp with time zone,
    "role_id" uuid,
    "brand_id" uuid,
    "agency_id" uuid,
    "first_name" text,
    "family_name" text,
    "auth_id" uuid
);


alter table "public"."profiles" enable row level security;

create table "public"."publishers" (
    "id" uuid not null default gen_random_uuid(),
    "title" character varying not null default ''::character varying,
    "slug" character varying not null default ''::character varying,
    "url" character varying default ''::character varying,
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "agency_id" uuid
);


alter table "public"."publishers" enable row level security;

create table "public"."roles" (
    "id" uuid not null default gen_random_uuid(),
    "title" text,
    "slug" character varying,
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "permission_id" uuid
);


alter table "public"."roles" enable row level security;

create table "public"."sizes" (
    "id" uuid not null default gen_random_uuid(),
    "created_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "updated_at" timestamp with time zone not null default (now() AT TIME ZONE 'utc'::text),
    "width" smallint,
    "height" smallint,
    "unit" "unitTypes"
);


alter table "public"."sizes" enable row level security;

CREATE UNIQUE INDEX agencies_domain_key ON public.agencies USING btree (domain);

CREATE UNIQUE INDEX agencies_pkey ON public.agencies USING btree (id);

CREATE UNIQUE INDEX brands_domain_key ON public.brands USING btree (domain);

CREATE UNIQUE INDEX brands_pkey ON public.brands USING btree (id);

CREATE UNIQUE INDEX campaigns_pkey ON public.campaigns USING btree (id);

CREATE UNIQUE INDEX campaigns_slug_key ON public.campaigns USING btree (slug);

CREATE UNIQUE INDEX creatives_pkey ON public.creatives USING btree (id);

CREATE UNIQUE INDEX formats_pkey ON public.formats USING btree (id);

CREATE UNIQUE INDEX permissions_pkey ON public.permissions USING btree (id);

CREATE UNIQUE INDEX profiles_pkey ON public.profiles USING btree (id);

CREATE UNIQUE INDEX publishers_pkey ON public.publishers USING btree (id);

CREATE UNIQUE INDEX roles_pkey ON public.roles USING btree (id);

CREATE UNIQUE INDEX sizes_pkey ON public.sizes USING btree (id);

alter table "public"."agencies" add constraint "agencies_pkey" PRIMARY KEY using index "agencies_pkey";

alter table "public"."brands" add constraint "brands_pkey" PRIMARY KEY using index "brands_pkey";

alter table "public"."campaigns" add constraint "campaigns_pkey" PRIMARY KEY using index "campaigns_pkey";

alter table "public"."creatives" add constraint "creatives_pkey" PRIMARY KEY using index "creatives_pkey";

alter table "public"."formats" add constraint "formats_pkey" PRIMARY KEY using index "formats_pkey";

alter table "public"."permissions" add constraint "permissions_pkey" PRIMARY KEY using index "permissions_pkey";

alter table "public"."profiles" add constraint "profiles_pkey" PRIMARY KEY using index "profiles_pkey";

alter table "public"."publishers" add constraint "publishers_pkey" PRIMARY KEY using index "publishers_pkey";

alter table "public"."roles" add constraint "roles_pkey" PRIMARY KEY using index "roles_pkey";

alter table "public"."sizes" add constraint "sizes_pkey" PRIMARY KEY using index "sizes_pkey";

alter table "public"."agencies" add constraint "agencies_domain_key" UNIQUE using index "agencies_domain_key";

alter table "public"."brands" add constraint "brands_agency_id_fkey" FOREIGN KEY (agency_id) REFERENCES agencies(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."brands" validate constraint "brands_agency_id_fkey";

alter table "public"."brands" add constraint "brands_domain_key" UNIQUE using index "brands_domain_key";

alter table "public"."campaigns" add constraint "campaigns_agency_id_fkey" FOREIGN KEY (agency_id) REFERENCES agencies(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."campaigns" validate constraint "campaigns_agency_id_fkey";

alter table "public"."campaigns" add constraint "campaigns_brand_id_fkey" FOREIGN KEY (brand_id) REFERENCES brands(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."campaigns" validate constraint "campaigns_brand_id_fkey";

alter table "public"."campaigns" add constraint "campaigns_slug_key" UNIQUE using index "campaigns_slug_key";

alter table "public"."creatives" add constraint "creatives_agency_id_fkey" FOREIGN KEY (agency_id) REFERENCES agencies(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."creatives" validate constraint "creatives_agency_id_fkey";

alter table "public"."creatives" add constraint "creatives_campaign_id_fkey" FOREIGN KEY (campaign_id) REFERENCES campaigns(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."creatives" validate constraint "creatives_campaign_id_fkey";

alter table "public"."creatives" add constraint "creatives_format_id_fkey" FOREIGN KEY (format_id) REFERENCES formats(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."creatives" validate constraint "creatives_format_id_fkey";

alter table "public"."formats" add constraint "formats_agency_id_fkey" FOREIGN KEY (agency_id) REFERENCES agencies(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."formats" validate constraint "formats_agency_id_fkey";

alter table "public"."formats" add constraint "formats_publisher_id_fkey" FOREIGN KEY (publisher_id) REFERENCES publishers(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."formats" validate constraint "formats_publisher_id_fkey";

alter table "public"."formats" add constraint "formats_size_id_fkey" FOREIGN KEY (size_id) REFERENCES sizes(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."formats" validate constraint "formats_size_id_fkey";

alter table "public"."profiles" add constraint "profiles_agency_id_fkey" FOREIGN KEY (agency_id) REFERENCES agencies(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."profiles" validate constraint "profiles_agency_id_fkey";

alter table "public"."profiles" add constraint "profiles_auth_id_fkey" FOREIGN KEY (auth_id) REFERENCES auth.users(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."profiles" validate constraint "profiles_auth_id_fkey";

alter table "public"."profiles" add constraint "profiles_brand_id_fkey" FOREIGN KEY (brand_id) REFERENCES brands(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."profiles" validate constraint "profiles_brand_id_fkey";

alter table "public"."profiles" add constraint "profiles_role_id_fkey" FOREIGN KEY (role_id) REFERENCES roles(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."profiles" validate constraint "profiles_role_id_fkey";

alter table "public"."publishers" add constraint "publishers_agency_id_fkey" FOREIGN KEY (agency_id) REFERENCES agencies(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."publishers" validate constraint "publishers_agency_id_fkey";

alter table "public"."roles" add constraint "roles_permission_id_fkey" FOREIGN KEY (permission_id) REFERENCES permissions(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."roles" validate constraint "roles_permission_id_fkey";

set check_function_bodies = off;

CREATE OR REPLACE FUNCTION public.handle_new_user()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$begin
  insert into public.profiles (
    auth_id,
    first_name,
    family_name,
    brand_id,
    role_id,
    agency_id
  )
  values (
    new.id,
    new.raw_user_meta_data->>'first_name',
    new.raw_user_meta_data->>'family_name',
    (new.raw_user_meta_data->>'brand_id')::uuid,
    (new.raw_user_meta_data->>'role_id')::uuid,
    (new.raw_user_meta_data->>'agency_id')::uuid
  );
  return new;
end;$function$
;

grant delete on table "public"."agencies" to "anon";

grant insert on table "public"."agencies" to "anon";

grant references on table "public"."agencies" to "anon";

grant select on table "public"."agencies" to "anon";

grant trigger on table "public"."agencies" to "anon";

grant truncate on table "public"."agencies" to "anon";

grant update on table "public"."agencies" to "anon";

grant delete on table "public"."agencies" to "authenticated";

grant insert on table "public"."agencies" to "authenticated";

grant references on table "public"."agencies" to "authenticated";

grant select on table "public"."agencies" to "authenticated";

grant trigger on table "public"."agencies" to "authenticated";

grant truncate on table "public"."agencies" to "authenticated";

grant update on table "public"."agencies" to "authenticated";

grant delete on table "public"."agencies" to "service_role";

grant insert on table "public"."agencies" to "service_role";

grant references on table "public"."agencies" to "service_role";

grant select on table "public"."agencies" to "service_role";

grant trigger on table "public"."agencies" to "service_role";

grant truncate on table "public"."agencies" to "service_role";

grant update on table "public"."agencies" to "service_role";

grant delete on table "public"."brands" to "anon";

grant insert on table "public"."brands" to "anon";

grant references on table "public"."brands" to "anon";

grant select on table "public"."brands" to "anon";

grant trigger on table "public"."brands" to "anon";

grant truncate on table "public"."brands" to "anon";

grant update on table "public"."brands" to "anon";

grant delete on table "public"."brands" to "authenticated";

grant insert on table "public"."brands" to "authenticated";

grant references on table "public"."brands" to "authenticated";

grant select on table "public"."brands" to "authenticated";

grant trigger on table "public"."brands" to "authenticated";

grant truncate on table "public"."brands" to "authenticated";

grant update on table "public"."brands" to "authenticated";

grant delete on table "public"."brands" to "service_role";

grant insert on table "public"."brands" to "service_role";

grant references on table "public"."brands" to "service_role";

grant select on table "public"."brands" to "service_role";

grant trigger on table "public"."brands" to "service_role";

grant truncate on table "public"."brands" to "service_role";

grant update on table "public"."brands" to "service_role";

grant delete on table "public"."campaigns" to "anon";

grant insert on table "public"."campaigns" to "anon";

grant references on table "public"."campaigns" to "anon";

grant select on table "public"."campaigns" to "anon";

grant trigger on table "public"."campaigns" to "anon";

grant truncate on table "public"."campaigns" to "anon";

grant update on table "public"."campaigns" to "anon";

grant delete on table "public"."campaigns" to "authenticated";

grant insert on table "public"."campaigns" to "authenticated";

grant references on table "public"."campaigns" to "authenticated";

grant select on table "public"."campaigns" to "authenticated";

grant trigger on table "public"."campaigns" to "authenticated";

grant truncate on table "public"."campaigns" to "authenticated";

grant update on table "public"."campaigns" to "authenticated";

grant delete on table "public"."campaigns" to "service_role";

grant insert on table "public"."campaigns" to "service_role";

grant references on table "public"."campaigns" to "service_role";

grant select on table "public"."campaigns" to "service_role";

grant trigger on table "public"."campaigns" to "service_role";

grant truncate on table "public"."campaigns" to "service_role";

grant update on table "public"."campaigns" to "service_role";

grant delete on table "public"."creatives" to "anon";

grant insert on table "public"."creatives" to "anon";

grant references on table "public"."creatives" to "anon";

grant select on table "public"."creatives" to "anon";

grant trigger on table "public"."creatives" to "anon";

grant truncate on table "public"."creatives" to "anon";

grant update on table "public"."creatives" to "anon";

grant delete on table "public"."creatives" to "authenticated";

grant insert on table "public"."creatives" to "authenticated";

grant references on table "public"."creatives" to "authenticated";

grant select on table "public"."creatives" to "authenticated";

grant trigger on table "public"."creatives" to "authenticated";

grant truncate on table "public"."creatives" to "authenticated";

grant update on table "public"."creatives" to "authenticated";

grant delete on table "public"."creatives" to "service_role";

grant insert on table "public"."creatives" to "service_role";

grant references on table "public"."creatives" to "service_role";

grant select on table "public"."creatives" to "service_role";

grant trigger on table "public"."creatives" to "service_role";

grant truncate on table "public"."creatives" to "service_role";

grant update on table "public"."creatives" to "service_role";

grant delete on table "public"."formats" to "anon";

grant insert on table "public"."formats" to "anon";

grant references on table "public"."formats" to "anon";

grant select on table "public"."formats" to "anon";

grant trigger on table "public"."formats" to "anon";

grant truncate on table "public"."formats" to "anon";

grant update on table "public"."formats" to "anon";

grant delete on table "public"."formats" to "authenticated";

grant insert on table "public"."formats" to "authenticated";

grant references on table "public"."formats" to "authenticated";

grant select on table "public"."formats" to "authenticated";

grant trigger on table "public"."formats" to "authenticated";

grant truncate on table "public"."formats" to "authenticated";

grant update on table "public"."formats" to "authenticated";

grant delete on table "public"."formats" to "service_role";

grant insert on table "public"."formats" to "service_role";

grant references on table "public"."formats" to "service_role";

grant select on table "public"."formats" to "service_role";

grant trigger on table "public"."formats" to "service_role";

grant truncate on table "public"."formats" to "service_role";

grant update on table "public"."formats" to "service_role";

grant delete on table "public"."permissions" to "anon";

grant insert on table "public"."permissions" to "anon";

grant references on table "public"."permissions" to "anon";

grant select on table "public"."permissions" to "anon";

grant trigger on table "public"."permissions" to "anon";

grant truncate on table "public"."permissions" to "anon";

grant update on table "public"."permissions" to "anon";

grant delete on table "public"."permissions" to "authenticated";

grant insert on table "public"."permissions" to "authenticated";

grant references on table "public"."permissions" to "authenticated";

grant select on table "public"."permissions" to "authenticated";

grant trigger on table "public"."permissions" to "authenticated";

grant truncate on table "public"."permissions" to "authenticated";

grant update on table "public"."permissions" to "authenticated";

grant delete on table "public"."permissions" to "service_role";

grant insert on table "public"."permissions" to "service_role";

grant references on table "public"."permissions" to "service_role";

grant select on table "public"."permissions" to "service_role";

grant trigger on table "public"."permissions" to "service_role";

grant truncate on table "public"."permissions" to "service_role";

grant update on table "public"."permissions" to "service_role";

grant delete on table "public"."profiles" to "anon";

grant insert on table "public"."profiles" to "anon";

grant references on table "public"."profiles" to "anon";

grant select on table "public"."profiles" to "anon";

grant trigger on table "public"."profiles" to "anon";

grant truncate on table "public"."profiles" to "anon";

grant update on table "public"."profiles" to "anon";

grant delete on table "public"."profiles" to "authenticated";

grant insert on table "public"."profiles" to "authenticated";

grant references on table "public"."profiles" to "authenticated";

grant select on table "public"."profiles" to "authenticated";

grant trigger on table "public"."profiles" to "authenticated";

grant truncate on table "public"."profiles" to "authenticated";

grant update on table "public"."profiles" to "authenticated";

grant delete on table "public"."profiles" to "service_role";

grant insert on table "public"."profiles" to "service_role";

grant references on table "public"."profiles" to "service_role";

grant select on table "public"."profiles" to "service_role";

grant trigger on table "public"."profiles" to "service_role";

grant truncate on table "public"."profiles" to "service_role";

grant update on table "public"."profiles" to "service_role";

grant delete on table "public"."publishers" to "anon";

grant insert on table "public"."publishers" to "anon";

grant references on table "public"."publishers" to "anon";

grant select on table "public"."publishers" to "anon";

grant trigger on table "public"."publishers" to "anon";

grant truncate on table "public"."publishers" to "anon";

grant update on table "public"."publishers" to "anon";

grant delete on table "public"."publishers" to "authenticated";

grant insert on table "public"."publishers" to "authenticated";

grant references on table "public"."publishers" to "authenticated";

grant select on table "public"."publishers" to "authenticated";

grant trigger on table "public"."publishers" to "authenticated";

grant truncate on table "public"."publishers" to "authenticated";

grant update on table "public"."publishers" to "authenticated";

grant delete on table "public"."publishers" to "service_role";

grant insert on table "public"."publishers" to "service_role";

grant references on table "public"."publishers" to "service_role";

grant select on table "public"."publishers" to "service_role";

grant trigger on table "public"."publishers" to "service_role";

grant truncate on table "public"."publishers" to "service_role";

grant update on table "public"."publishers" to "service_role";

grant delete on table "public"."roles" to "anon";

grant insert on table "public"."roles" to "anon";

grant references on table "public"."roles" to "anon";

grant select on table "public"."roles" to "anon";

grant trigger on table "public"."roles" to "anon";

grant truncate on table "public"."roles" to "anon";

grant update on table "public"."roles" to "anon";

grant delete on table "public"."roles" to "authenticated";

grant insert on table "public"."roles" to "authenticated";

grant references on table "public"."roles" to "authenticated";

grant select on table "public"."roles" to "authenticated";

grant trigger on table "public"."roles" to "authenticated";

grant truncate on table "public"."roles" to "authenticated";

grant update on table "public"."roles" to "authenticated";

grant delete on table "public"."roles" to "service_role";

grant insert on table "public"."roles" to "service_role";

grant references on table "public"."roles" to "service_role";

grant select on table "public"."roles" to "service_role";

grant trigger on table "public"."roles" to "service_role";

grant truncate on table "public"."roles" to "service_role";

grant update on table "public"."roles" to "service_role";

grant delete on table "public"."sizes" to "anon";

grant insert on table "public"."sizes" to "anon";

grant references on table "public"."sizes" to "anon";

grant select on table "public"."sizes" to "anon";

grant trigger on table "public"."sizes" to "anon";

grant truncate on table "public"."sizes" to "anon";

grant update on table "public"."sizes" to "anon";

grant delete on table "public"."sizes" to "authenticated";

grant insert on table "public"."sizes" to "authenticated";

grant references on table "public"."sizes" to "authenticated";

grant select on table "public"."sizes" to "authenticated";

grant trigger on table "public"."sizes" to "authenticated";

grant truncate on table "public"."sizes" to "authenticated";

grant update on table "public"."sizes" to "authenticated";

grant delete on table "public"."sizes" to "service_role";

grant insert on table "public"."sizes" to "service_role";

grant references on table "public"."sizes" to "service_role";

grant select on table "public"."sizes" to "service_role";

grant trigger on table "public"."sizes" to "service_role";

grant truncate on table "public"."sizes" to "service_role";

grant update on table "public"."sizes" to "service_role";

create policy "Enable read access for authenicated users"
on "public"."agencies"
as permissive
for select
to authenticated
using (true);


create policy "Enable agency-scoped read access for authenticated"
on "public"."brands"
as permissive
for select
to authenticated
using ((EXISTS ( SELECT 1
   FROM profiles
  WHERE ((profiles.auth_id = auth.uid()) AND (profiles.agency_id = brands.agency_id)))));


create policy "Enable agency-scoped read access for authenticated"
on "public"."campaigns"
as permissive
for select
to authenticated
using ((EXISTS ( SELECT 1
   FROM profiles
  WHERE ((profiles.auth_id = auth.uid()) AND (profiles.agency_id = campaigns.agency_id)))));


create policy "Enable agency-scoped read access for authenticated"
on "public"."creatives"
as permissive
for select
to authenticated
using ((EXISTS ( SELECT 1
   FROM profiles
  WHERE ((profiles.auth_id = auth.uid()) AND (profiles.agency_id = creatives.agency_id)))));


create policy "Enable read access for all users"
on "public"."formats"
as permissive
for select
to public
using (true);


create policy "Enable read access for own profile"
on "public"."profiles"
as permissive
for select
to authenticated
using ((auth_id = auth.uid()));


create policy "Enable read access for all users"
on "public"."sizes"
as permissive
for select
to public
using (true);



