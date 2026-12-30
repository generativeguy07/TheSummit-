# TheSummit

A minimalist, dark-mode mobile-first trekking planner for trails across **Karnataka**, **Kerala**, and **Maharashtra**.

> **Status — Early / Basic Version:** This is the basic version of **TheSummit** and is still an active work in progress. There is a lot more to build, refine, and expand—including additional Indian states and trails, live transport/seat availability integrations, richer offline maps, and deeper user trip customization.

## What's Included
- **State & District Trail Explorer:** Browse 18 curated Western Ghats treks grouped by state and district with interactive 3D card carousels.
- **Trail Details & Maps:** Overview, difficulty, distance, timings, month-by-month season guide, full-day indicators, exact routes from Bengaluru, official permit portal links, and direct **Open in Google Maps** buttons.
- **5-Step Journey Planner:** Plan trips with Private Transport (fuel + toll estimates) or Public Transport (**Bus**, **Train**, and **Flight** from Bengaluru and regional hubs), official operator booking links, homestay options, and full back navigation.
- **My Plans & My Activity:** Auto-generated day-by-day itineraries, per-person cost breakdowns, packing checklists, trek completion tracking, and optional **Supabase** cloud sync.

## Deploy on GitHub Pages
1. Create a GitHub repository named `TheSummit`.
2. Upload the files inside `TheSummit/` (`index.html`, `manifest.json`, `.nojekyll`, `README.md`, `LICENSE`, and `supabase/schema.sql`) directly to the root of your `main` branch. All trail and transport photos are already embedded inside `index.html`, so you do not need to upload any separate `.jpg` files or subfolders.
3. Go to **Settings → Pages → Build and deployment**, set **Source** to **Deploy from a branch**, select **`main`** and **`/ (root)`**, and click **Save**.
4. Your site will publish at `https://<your-username>.github.io/TheSummit/`.

## Optional: Supabase Cloud Sync
1. Create a free project on [Supabase](https://supabase.com/).
2. Run `supabase/schema.sql` in the Supabase **SQL Editor**.
3. Open **TheSummit**, tap the cloud icon in the header, and enter your Supabase Project URL and Anon Key.

## Project Structure
```text
TheSummit/
├── index.html          # Self-contained app with all images embedded
├── manifest.json       # Web app manifest
├── .nojekyll           # Static serving for GitHub Pages
├── .gitignore
├── LICENSE
├── README.md
└── supabase/
    └── schema.sql      # PostgreSQL table & RLS policy
```

## License
MIT License — see [LICENSE](./LICENSE).
