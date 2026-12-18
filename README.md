# DreamBook Guardian — Dreamcatchers M.C. Kansas City

**Ride with confidence. Return with certainty.**

DreamBook Guardian is the Dreamcatchers M.C. rider platform, built for experienced riders (40-75) who invest in quality equipment and prioritize getting home safely. Dependability over novelty: Crash Guard crash detection (AlienNode kinematic engine), medical card alerts, check-in timer, parked theft protection, weather voice, dashcam, push-to-talk intercom, live pack map, spoken guidance, fuel range, and preventative-maintenance reminders.

Engineered to a measurable standard with published status, and a reference standard stack applied honestly: MISRA C:2025, ISO 26262-12, NIST SP 800-218, MIL-STD-810, IP67/IP68. No certification or compliance claimed that has not been earned; no system can guarantee a safe outcome.

Live: https://deamcarchersmc.com - App: /dreambook - Manual: /manual - Standard: /guardian-standard - By Howard Rice Media.

# Dreamcatchers M.C. KC.MO — Cloudflare PWA v2.0.0

Redesigned to follow the approved six-screen reference: charcoal/copper/blue, compact photo menu, bottom navigation, optional Stripe checkout, order timeline, kitchen, television pickup board and admin tiles. Food thumbnails are illustrative crops from the supplied concept; replace with actual clubhouse photos as desired. No menu prices or required donations. The checkout screen links to Stripe-hosted payment collection rather than collecting card details in this app. Cash App Pay is available only if Stripe offers it for the merchant and payment flow.

## Deploy on Cloudflare

1. Install Node.js, extract this ZIP, open a terminal in the project directory and run `npm install` then `npx wrangler login`.
2. Create the database with `npx wrangler d1 create dreamcatchers-donations` (or reuse the v1.1 donation database ID). Put its returned ID in `wrangler.toml`. Do not use the older priced-menu database without a migration.
3. Run `npm run db:remote` to create the schema (including the new catalog_override table). This is additive for v1.1. Back up existing data first.
4. Run `npx wrangler secret put STAFF_SECRET` and choose a strong random secret, NOT 1234. Staff use this to unlock Kitchen and Admin.
5. Optional: create an approved, customer-chosen-amount Stripe Payment Link for voluntary general support. Set `DONATION_LINK` in `wrangler.toml` to its HTTPS buy.stripe.com URL. Enable eligible payment methods in Stripe. The app does not collect card details, link payments to orders, or track donation revenue. Confirm merchant and licensing eligibility before launch.
6. For web push, generate VAPID keys once using `npm run push:keys`. Set `VAPID_PUBLIC_KEY` and `VAPID_PRIVATE_KEY` with `npx wrangler secret put` for each; set `VAPID_SUBJECT` to a monitored contact email in wrangler.toml. Test delivery on actual devices. On iPhone, install from Safari via Add to Home Screen before enabling web push.
7. `npm run deploy`. Open the resulting HTTPS address. For a branded URL, add your owned custom domain in Cloudflare Workers & Pages > your Worker > Settings > Domains & Routes. No ChatGPT URL or branding is needed once independently hosted.

## Local development

`npm run db:local` then `npm run dev`; set `STAFF_SECRET` in a local `.dev.vars` file. The separate double-click HTML is a self-contained simulation; download and open it in a desktop browser with JavaScript enabled. Demo PIN 1234. It does not send real payments or network push. Browser viewers that block JavaScript will show a static menu only.

## Daily use

- Menu: Food, Drinks, Snacks, Specials; search, quantity controls, notes and table references.
- Cart: submit order without payment. Optional donations are independent of fulfillment.
- Tracking: Received, Preparing, Ready, Collected; opt in to notifications.
- Kitchen: enter staff secret; start preparation, mark ready, mark collected. Use the stage tabs to see each group.
- Pickup Board: ready and preparing order numbers only. Full-screen button for TV. No customer names.
- Admin: menu editor supports adding, editing, moving and publishing items; sold-out controls, counts and popular-item analytics (latest 300 orders), notifications, update and connection panels. Menu changes sync on polling. Use Cloudflare deployments to publish software updates; increment APP_VERSION in wrangler.toml and cache version in public/sw.js. Staff can check for new releases in the app. Not an arbitrary remote code installer.
- QR: `pip install 'qrcode[pil]'` then `python make-qr.py https://YOUR-LIVE-URL menu-qr.png`. Print it for tables. Admin can share the deployed URL.

## Validation and limitations

The front end was exercised in Chromium at phone and tablet sizes using the standalone HTML injected into a browser page (direct local file navigation blocked by the test environment). Tested: menu thumbnails, cart, placing orders, staff login, status changes, ready tracking, pickup board, menu edits. Source syntax checked. The Worker, D1, Stripe and actual background push have not been deployed or live-tested. The design follows the reference but is responsive, not a pixel-for-pixel static image. Payment fields are simulated only in the local preview. In production they appear at Stripe's hosted checkout; this can look different from the reference. Stock food thumbnails are concept illustrations and other items use icons. No representation of charitable or tax-exempt status is made. Confirm licensing, taxes, privacy and merchant rules, apply Cloudflare rate limiting and staff access protections, backups, and test on real devices before launch. Verify web-push compatibility in the deployed runtime. 

## Production database provisioning update
The dedicated D1 database `dreamcatchers-donations` was created on Cloudflare and verified with all four application tables and the orders_status index. Database ID `b3b2f930-f759-46c1-b6e7-302bc974ff07` is set in wrangler.toml. Worker upload and domain routing remain pending. Use the launcher to verify the existing database and deploy.

## Dream Vision · 3.5.0

Extract Dreamcatchers-Cloudflare-Ready.zip. For the existing Worker verify D1, domain and production variables before deploying. Run npm install, npx wrangler login, optionally npx wrangler secret put YOUTUBE_API_KEY (YouTube Data API v3 enabled, restricted to this API), then npm run deploy. Keep STAFF_SECRET. Workers AI uses the AI binding and may incur usage charges. No client keys. Run node test-vision.mjs with Node 24 to test against SQLite with mocked providers.

Visit /vision or Bike Night → Dream Vision. In Menu → Admin → News, Events & Vision, publish or remove YouTube links and check discovery status. Refresh checks two KC queries with strict SafeSearch, keyword filters, availability checks and AI selection. Results publish automatically without human review. AI uses metadata only and falls back to keyword ranking on failure. The latest 30 picks appear. Removed IDs stay blocked until staff manually re-add them. The hourly trigger at minute 12 checks a persistent 72-hour deadline and retries failed searches hourly. A manual check resets the interval.

Dream Vision sits next to Club news. Axiom0 is the video host persona for Workers AI, independent of the optional ride assistant. Only public playlist metadata goes to the model. A changed lineup gets up to three mood picks during background refresh. Curated cues and local sorting work immediately, including before the first refresh. The device remembers only the selected mix. Public playlists can be cached for 30 seconds. Without API search, two creator feeds (JuicyMike_TJ and kcghostrider) are checked with local relevance filters, YouTube oEmbed and AI selection. Feeds do not provide API SafeSearch or guarantee playback. Check Admin for the latest result.

## Club Pages · 3.6.0

Open /menu?view=admin → Club Pages to manage /events, /gallery, /merch, /routes and /community. See Instructions & Developer for the full workflow. Hidden entries stay in D1. Public calendars use Central time. The clock follows the device clock converted to America/Chicago. Merch is supporter-only and checkout requires a staff-provided Stripe Payment Link. Confirm partner details and dates before marking a proposal confirmed. Route suggestions use Google Maps directions and may reroute.

Run node test-club.mjs with Node 24 for publishing, hiding, stale edit, access and payment link checks. The Worker creates club_pages on first use, with one-time starter entries. Uploaded photos are compressed in the browser and stored as JPEGs in D1.

## Monthly calendar · 3.7.0

Open /events. Select a date or choose a category, including Chiefs, NFL game and Biker roundup. The 2026 regular-season ESPN scoreboard snapshot covers weeks 1–18. Unconfirmed kickoffs stay off the grid. Twice daily during those weeks the Worker checks ESPN for kickoff changes in the current and following three weeks. Staff overrides take priority. Club Pages → Rides & Events includes search and multi-day listings. Calendar and event dates use America/Chicago. Google Calendar game duration is an estimate. Photos on the event, route and community pages also have separate editable Gallery listings.

## Navigation checks · 3.7.1

More stays open through touch focus changes. The scheduled Worker checks deployed navigation links, section IDs, page titles and shared menu assets every 15 minutes. Staff can inspect the latest result or run it again under Admin → Club Pages → Navigation checks. The server check does not emulate taps. Run node test-navigation.mjs for the monitor test with an intentionally broken fixture.

## Clubhouse support and Gallery · 3.7.2

/donate is separate from food ordering. Only configure DONATION_LINK with the club’s approved live Stripe payment link. The page offers directions without a link and collects no donor details. The Gallery retains alt text and presents photos without captions.

## Kansas City rides · 3.7.3

Ten editorial picks with Google Maps waypoints, difficulty estimates and Missouri and Kansas road conditions. Staff edits take precedence. Community cards retain project headings and status without captions.

## Waze · 3.7.6

Road hazards and Ride Routes open the Kansas City Waze map. Venue and route links use Waze address searches. DreamBook passes the next checkpoint coordinates to Waze on request. No Waze incident data is imported.

## Dream TV, kitchen switch, new-order alerts, cancel & clear board, VIP finish · 3.8.0

**Dream TV (/tv).** Dream Vision's playlist now also runs as a 24/7 channel. Everyone watching sees the same video at the same moment, with an Up next guide, an ON AIR badge and tap-for-sound. It uses the reusable `channel-player.js` web component (no dependencies). Lengths come from the YouTube Data API when `YOUTUBE_API_KEY` is set and are stored in the new `vision_dur` table. Without the key, staff can type lengths in Admin → News, Events & Vision → Dream TV, and players learn lengths as videos play. Channel settings (name, shuffle, restart) live in `vision_tv`. API: `GET /api/tv` (public, cached 60 s), `GET/POST /api/staff/tv`. Dream TV is in the club nav and in the navigation monitor.

**Kitchen open/closed.** Kitchen → 🟢/🔴 switch with an optional customer message. Closed shows a banner on the menu and cart, disables ordering, and `POST /api/orders` returns 403. State lives in `kitchen_state`, which is created on first use and also in schema.sql. API: `GET /api/kitchen`, `POST /api/staff/kitchen {open, message}`. The menu config includes `kitchen`.

**New-order alerts.** Each new order pushes to every kitchen device that tapped 🔔 *New-order alerts on this device*. Those subscriptions are stored in `subscriptions` under order_id `__kitchen__`, and `POST /api/staff/kitchen-alerts` saves one. The open Kitchen screen also chimes and shows the order number. Phone alerts need `VAPID_PUBLIC_KEY` / `VAPID_PRIVATE_KEY` and a real `VAPID_SUBJECT` email in wrangler.toml.

**Cancel & clear board.** Staff can cancel any order that is not collected yet (Received, Preparing or Ready). `POST /api/staff/board-clear {all:false}` marks ready orders collected. `{all:true}` (End of night) also cancels orders not yet ready.

**VIP finish.** `public/vip.css` loads after each page's styles on every page. It adds engraved Cinzel headings, spaced kickers, a glass header with a copper hairline, glass cards, pill buttons and copper focus rings. It is cosmetic only, and the approved palette and layouts are unchanged. Delete the `<link href="/vip.css">` line on any page to opt out.

**Deploy.** Cloudflare Workers Builds is connected to this repo. Every push to `main` unpacks `Dreamcatchers-Cloudflare-Ready.zip` and runs `wrangler deploy` with the same Worker, D1, routes, crons and secrets. No new cron triggers were added. Run `npm run db:remote` once for the new tables, or let them create themselves on first use. Bump `APP_VERSION` and the `CACHE` name in `public/sw.js` with each release.
## Crash Guard · 3.9.0

DreamBook → Crash Guard (signed-in members, hidden for prospects) turns the rider's iPhone into a crash detector while DreamBook is open: DeviceMotion impact (>3.5g) and tumbling (>320°/s), GPS speed drop (>18 mph to <6 mph), optional microphone loudness (level only, never recorded) and an optional one-photo camera snapshot on trigger, plus speaker alarm/voice and vibration. Two distinct signals within 4 seconds start a 30-second countdown with a large I'M OK cancel; no tap (or Send alert now) posts `POST /api/dreambook?crash=1` with location, impact, signals and the small JPEG snapshot. The Worker validates the member, rejects prospects, rate-limits to 3 alerts/hour/member, stores the alert in `crash_alerts` (created on first use) and posts it to the club feed with a map link. Failed sends queue on the phone and retry when back online. A parked Simulate button tests the countdown without riding.

Limits: web sensors only run in the foreground with the screen awake — iOS pauses them when the phone locks or DreamBook is backgrounded, and Apple's native Crash Detection has no public API for other apps, so Crash Guard complements it (keep Settings → Emergency SOS Crash Detection on). There is no member push registry yet, so alerts reach members as a club-feed post, not a phone push. Thresholds need tuning on real rides. Run `node test-crash.mjs` for endpoint tests (local DB only — never test alerts against the live feed).
## Rider tools · 3.10.0

DreamBook → Rider tools (members only): crash/SOS/check-in/theft phone push alerts (member_push subscriptions, existing VAPID keys, dead subscriptions pruned; iPhone requires the installed home-screen app), emergency contact + medical card attached to crash alerts (members only), check-in timer swept by the existing 5-minute cron (overdue → club feed + push, once), parked theft/motion alert (foreground only), Open-Meteo weather voice warnings, fuel range + pack fuel (lowest first, voice warning under 30 mi), maintenance reminders by odometer, BLE sensor panel (Android/Chrome only — iPhone Safari has no Web Bluetooth; TPMS decoding best-effort), dashcam loop (60s segments, last 3 in IndexedDB on the phone, never uploaded, crash saves latest), push-to-talk intercom + live rider camera (WebRTC mesh via API signaling in rtc_signals; a few riders per room; live view is in-app, linked from Dream TV, not YouTube ingest), and spoken turn-by-turn from calculated road directions (300m warning + at-turn call) with checkpoint bearing/distance guidance when no directions exist. API: `POST/GET /api/dreambook?rider=1` actions push-subscribe/-unsubscribe, profile, checkin-set/-done, fuel, maintenance-add/-done/-delete, theft-alert, rtc-send/-poll. Tests: `node test-rider.mjs` (local DB only).
## AlienNode crash engine · 3.11.0

Howard's Rust/WASM kinematic core ported to JS (`public/crash-engine.js`, no Rust toolchain in the zip deploy): states Nominal / TractionLossPredicted (experimental, gated behind the phone-mounted toggle — phone axes are not bike axes) / BallisticTrajectory (free-fall <0.25g, timeout exit) / ImpactConfirmed (>7.5g nominal, >6.0g from traction loss, >5.5g from ballistic) / SwarmBeaconActive (packet on transition, then 10s interval beacon — no per-tick spam) / DeadManTriangulated. Complementary-filter roll/pitch (0.985 gyro + 0.015 accel), yaw-divergence traction prediction, distress packet fields (state, impact energy 0.5v² J/kg, heading, roll, position) in the crash alert + feed post. Swarm dead-man runs client-side from the ride pack roster: a rider silent >30s while last moving >4 m/s raises a DeadManTriangulated alert with extrapolated position (no gravity-integrating dead reckoning), once per disappearance, never when the ride has ended. Thresholds are configurable in the engine and peaks are logged for tuning; web IMU is ~60Hz and may clip, so predictive state is experimental. Tests: `node test-engine.mjs` (synthetic IMU: nominal, traction loss, ballistic→impact, ballistic timeout, direct impact, dead-man sweep).
