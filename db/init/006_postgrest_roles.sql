-- Rol anónimo (solo lectura)
do $$
begin
  if not exists (select 1 from pg_roles where rolname = 'web_anon') then
    create role web_anon nologin;
  end if;
end
$$;

-- Usuario con el que PostgREST se conecta a Postgres
do $$
begin
  if not exists (select 1 from pg_roles where rolname = 'authenticator') then
    create role authenticator noinherit login password 'authpass';
  end if;
end
$$;

grant web_anon to authenticator;

-- Permisos de lectura
grant usage on schema vr to web_anon;
grant select on all tables in schema vr to web_anon;

-- Que futuras tablas en vr también tengan SELECT por defecto
alter default privileges in schema vr grant select on tables to web_anon;


-- ---  Permisos para el esquema UNI ---
grant usage on schema uni to web_anon;
grant select on all tables in schema uni to web_anon;
alter default privileges in schema uni grant select on tables to web_anon;
