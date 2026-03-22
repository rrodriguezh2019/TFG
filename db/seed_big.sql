BEGIN;

-- =========================
-- 1) USERS (100)
-- =========================
INSERT INTO vr.users (username, full_name)
SELECT
  'user_' || gs::text,
  'Usuario ' || gs::text
FROM generate_series(1, 100) gs
ON CONFLICT (username) DO NOTHING;

-- =========================
-- 2) EXPERIENCES (60)
-- =========================
INSERT INTO vr.experiences (title, category, difficulty)
SELECT
  'Experience ' || gs::text,
  (ARRAY['cultura','exposicion','formacion','salud','juego','educacion'])[1 + (gs % 6)],
  1 + (gs % 5)
FROM generate_series(1, 60) gs;

-- =========================
-- 3) SESSIONS (500)
-- started_at NOT NULL
-- ended_at: ~35% NULL, ~65% > started_at
-- =========================
WITH base AS (
  SELECT
    (SELECT id FROM vr.users ORDER BY random() LIMIT 1)        AS user_id,
    (SELECT id FROM vr.experiences ORDER BY random() LIMIT 1)  AS experience_id,
    now() - (random() * interval '45 days')                    AS started_at,
    random()                                                   AS r
  FROM generate_series(1, 500)
)
INSERT INTO vr.sessions (user_id, experience_id, started_at, ended_at)
SELECT
  user_id,
  experience_id,
  started_at,
  CASE
    WHEN r < 0.35 THEN NULL
    ELSE started_at + (interval '5 minutes' + random() * interval '2 hours')
  END AS ended_at
FROM base;

COMMIT;
