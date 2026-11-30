alter table public.member_prefs add column if not exists skip_dates jsonb not null default '[]'::jsonb;
comment on column public.member_prefs.skip_dates is 'Date ranges [{from,to,note}] whose duties are left out of the alarm Shortcut and the roster calendar feed (leave, holidays). Kept outside prefs because the web app upserts prefs as a whole.';
