-- Cole este script no Supabase: menu SQL Editor > New query > Run
create table if not exists tablets  (id text primary key, data jsonb not null);
create table if not exists usos     (id text primary key, data jsonb not null);
create table if not exists gestores (id text primary key, data jsonb not null);

alter table tablets  enable row level security;
alter table usos     enable row level security;
alter table gestores enable row level security;

create policy "acesso_app" on tablets  for all to anon using (true) with check (true);
create policy "acesso_app" on usos     for all to anon using (true) with check (true);
create policy "acesso_app" on gestores for all to anon using (true) with check (true);

-- Pasta de fotos (cada colaborador ganha uma subpasta primeironome_matricula)
insert into storage.buckets (id, name, public) values ('fotos','fotos', true) on conflict do nothing;
create policy "fotos_ler"     on storage.objects for select to anon using (bucket_id='fotos');
create policy "fotos_enviar"  on storage.objects for insert to anon with check (bucket_id='fotos');
create policy "fotos_excluir" on storage.objects for delete to anon using (bucket_id='fotos');
