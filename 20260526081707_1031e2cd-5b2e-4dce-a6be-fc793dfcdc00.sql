
-- Storage bucket for album photos (public read)
insert into storage.buckets (id, name, public) values ('album-photos', 'album-photos', true)
on conflict (id) do nothing;

-- Public storage policies: anyone can read; anyone can upload/update/delete in this bucket
create policy "Public read album-photos"
  on storage.objects for select
  using (bucket_id = 'album-photos');

create policy "Public insert album-photos"
  on storage.objects for insert
  with check (bucket_id = 'album-photos');

create policy "Public update album-photos"
  on storage.objects for update
  using (bucket_id = 'album-photos');

create policy "Public delete album-photos"
  on storage.objects for delete
  using (bucket_id = 'album-photos');

-- Table mapping moment index -> uploaded image url
create table public.photo_overrides (
  idx integer primary key,
  image_url text not null,
  updated_at timestamptz not null default now()
);

alter table public.photo_overrides enable row level security;

create policy "Anyone can read photo_overrides"
  on public.photo_overrides for select
  using (true);

create policy "Anyone can insert photo_overrides"
  on public.photo_overrides for insert
  with check (true);

create policy "Anyone can update photo_overrides"
  on public.photo_overrides for update
  using (true);

create policy "Anyone can delete photo_overrides"
  on public.photo_overrides for delete
  using (true);
