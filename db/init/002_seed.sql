insert into vr.users (username, full_name)
values
  ('ana', 'Ana Pérez'),
  ('luis', 'Luis García'),
  ('marta', 'Marta López')
on conflict (username) do nothing;

insert into vr.experiences (title, category, difficulty)
values
  ('Museo Virtual', 'cultura', 2),
  ('Simulador de Alturas', 'exposicion', 4),
  ('Entrenamiento Quirurgico', 'formacion', 5);

insert into vr.sessions (user_id, experience_id, started_at, ended_at)
values
  (
    (select id from vr.users where username = 'ana'),
    (select id from vr.experiences where title = 'Museo Virtual'),
    now() - interval '2 days',
    now() - interval '2 days' + interval '25 minutes'
  ),
  (
    (select id from vr.users where username = 'luis'),
    (select id from vr.experiences where title = 'Simulador de Alturas'),
    now() - interval '1 day',
    now() - interval '1 day' + interval '10 minutes'
  ),
  (
    (select id from vr.users where username = 'marta'),
    (select id from vr.experiences where title = 'Entrenamiento Quirurgico'),
    now() - interval '3 hours',
    null
  );
