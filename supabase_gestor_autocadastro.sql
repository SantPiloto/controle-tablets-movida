-- Execute no Supabase SQL Editor para habilitar o primeiro acesso de gestores
-- já cadastrados, mas ainda sem e-mail.
create or replace function public.registrar_gestor()
returns boolean
language plpgsql
security definer
set search_path = public, auth, pg_temp
as $$
declare
  v_user_id uuid := auth.uid();
  v_email text;
  v_confirmed_at timestamptz;
  v_metadata jsonb;
  v_matricula text;
  v_id text;
  v_data jsonb;
  v_email_atual text;
begin
  if v_user_id is null then
    raise exception 'É necessário entrar com uma conta confirmada.';
  end if;

  select lower(btrim(u.email)), u.email_confirmed_at, u.raw_user_meta_data
    into v_email, v_confirmed_at, v_metadata
    from auth.users u
   where u.id = v_user_id;

  if v_email is null or v_confirmed_at is null then
    raise exception 'Confirme seu e-mail antes de concluir o cadastro.';
  end if;

  if v_metadata->>'cadastro_gestor' is distinct from 'true' then
    raise exception 'Este acesso não está aguardando cadastro de gestor.';
  end if;

  v_matricula := regexp_replace(coalesce(v_metadata->>'matricula', ''), '[[:space:].-]', '', 'g');
  v_id := 'g' || regexp_replace(v_matricula, '[^A-Za-z0-9_]', '', 'g');

  if v_matricula = '' or v_id = 'g' then
    raise exception 'Informe uma matrícula válida.';
  end if;

  perform pg_advisory_xact_lock(hashtext(v_email));

  select g.data
    into v_data
    from public.gestores g
   where g.id = v_id
     and regexp_replace(coalesce(g.data->>'matricula', ''), '[[:space:].-]', '', 'g') = v_matricula
   for update;

  if not found then
    raise exception 'Matrícula indisponível para cadastro como gestor.';
  end if;

  v_email_atual := lower(btrim(coalesce(v_data->>'email', '')));
  if v_email_atual <> '' then
    if v_email_atual = v_email then
      return true;
    end if;
    raise exception 'Matrícula indisponível para cadastro como gestor.';
  end if;

  if exists (
    select 1
      from public.gestores g
     where g.id <> v_id
       and lower(btrim(coalesce(g.data->>'email', ''))) = v_email
  ) then
    raise exception 'Este e-mail já está vinculado a outro gestor.';
  end if;

  update public.gestores
     set data = coalesce(data, '{}'::jsonb) || jsonb_build_object('email', v_email)
   where id = v_id;

  return true;
end;
$$;

revoke all on function public.registrar_gestor() from public, anon;
grant execute on function public.registrar_gestor() to authenticated;
