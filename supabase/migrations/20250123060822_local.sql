alter table "public"."templates" add column "format_id" uuid not null;

alter table "public"."templates" add constraint "templates_format_id_fkey" FOREIGN KEY (format_id) REFERENCES formats(id) ON UPDATE CASCADE ON DELETE CASCADE not valid;

alter table "public"."templates" validate constraint "templates_format_id_fkey";


