alter table "public"."campaigns" add column "ended_at" timestamp with time zone default (now() AT TIME ZONE 'utc'::text);

alter table "public"."campaigns" add column "started_at" timestamp with time zone default (now() AT TIME ZONE 'utc'::text);


