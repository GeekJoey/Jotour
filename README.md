# Europe Trip Planner

Static trip-planning app for day-by-day itineraries with optional travel segments, multiple tasks per slot, and photo previews attached to each activity.

## Deploy From GitHub To Vercel

1. Create or choose a GitHub repository for this folder.
2. Commit these files and push them to GitHub.
3. Create a Vercel project from that GitHub repo.
4. Let Vercel deploy the repo root as a static site.

## Connect Supabase

1. Create a new Supabase project.
2. Run [`supabase-schema.sql`](./supabase-schema.sql) in the SQL editor.
3. Open [`supabase-config.js`](./supabase-config.js) and paste your project URL, anon key, and trip slug.
4. Commit and push that file to GitHub.
5. Redeploy on Vercel.

The app will auto-connect from `supabase-config.js` on load. The on-page database panel still works as a fallback if you want to override values locally.

The app stores the whole itinerary as JSON in one `trip_plans` row, so it stays simple to deploy and easy to sync from the browser.

## Data model

- `trip_plans.slug`: unique key for one trip
- `trip_plans.name`: human-friendly trip name
- `trip_plans.state`: full app state as JSON
- `trip_plans.updated_at`: last sync time
