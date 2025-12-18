alter table "public"."profiles" drop column "avatar_url";

alter table "public"."profiles" add column "avatar_id" uuid;

alter table "public"."profiles" add constraint "profiles_avatar_id_fkey" FOREIGN KEY (avatar_id) REFERENCES avatars(id) ON UPDATE CASCADE ON DELETE SET NULL not valid;

alter table "public"."profiles" validate constraint "profiles_avatar_id_fkey";

create policy "Enable read for authenticated users"
on "public"."avatars"
as permissive
for select
to authenticated
using (true);



