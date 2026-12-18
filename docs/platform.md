# The archived platform

The live platform was a Next.js 15 (T3 stack, tRPC, Tailwind) app. Its full source is kept at the git tag **`platform-archive`** (commit `2cab028`). To look at or run it again:

```sh
git worktree add ../widget-platform platform-archive
cd ../widget-platform && bun install && bun run dev
```

## What it did

- **Hack Club sign-in** (`src/server/auth.ts`, `src/app/api/auth/*`): OAuth against Hack Club identity, sessions stored in Postgres, `widget_session` cookie.
- **Projects** (`src/server/api/routers/projects.ts`, `src/server/postgres-store.ts`): drafts and submissions in Postgres tables `widget_sessions`, `widget_projects`, `widget_timeline_events`. Screenshots under 1 MB were stored inline.
- **Submissions to Airtable** (`src/server/airtable.ts`): each submission was also written to the YSWS Airtable table.
- **Sidekick review API** (`src/app/api/sidekick/route.ts`): a `SIDEKICK_SECRET`-protected endpoint the review tool used to list projects, read timelines, and record review actions.

## Environment it needed

`HACK_CLUB_CLIENT_ID`, `HACK_CLUB_CLIENT_SECRET`, `HACK_CLUB_SCOPES`, `HACKCLUB_REDIRECT_URI`, `POSTGRES_URL`, `SIDEKICK_SECRET`, `AIRTABLE_TOKEN`, `AIRTABLE_BASE_ID`, `AIRTABLE_TABLE_ID`.

## Data

The project data is still in the Orchard Postgres database `widget-primary` (project "Widget", org YSWS). It was not deleted when the site went static. The live site is the original page exported statically, with the platform tab showing a closed notice.
