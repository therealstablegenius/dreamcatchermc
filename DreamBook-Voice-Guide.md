# DreamBook Ride Mode™ 3.1
One Pack. One Connection. One Destination.

## Phone setup
After deployment open /dreambook.html over HTTPS and add it to your home screen. While parked pair your speaker, helmet or stereo through the phone’s Bluetooth settings. Select media playback on both devices. Expand Audio check, tap Test spoken alert and confirm the voice actually comes from your accessory. Phone calls, navigation apps, silent settings and output changes can interrupt speech. Recheck before departure.

Sign in with a club code, open Ride Mode and choose Going to register. Confirm ready with your chapter. Enable spoken alerts and opt into location sharing separately. Keep the screen visible and Ride Mode open. Hiding it stops GPS. Use controls only while stopped. Alerts depend on connectivity and the open app. There is no emergency dispatch, guaranteed delivery or background monitoring.

## Captain checklist
Create a club ride, multi-club ride, charity event or rally. Share the invitation or use the automatic club feed card. All participating clubs use member codes issued in this deployment. Any eligible full member can join. Registration records attendance intent only. Handle fees separately. Assign a registered Tail Gunner or transfer leadership. Add the starting point first and destination last, using coordinates or GPX. For directions set MAPBOX_TOKEN. Save the itinerary before leaving. Check the roster and select KSU for a two-minute countdown. Confirm all riders are ready independently.

Distance alerts compare each rider to the captain. Gray indicates no recent fix, including riders who opted out. Next stop uses named checkpoints. Estimated minutes use current speed and straight-line distance. These are rough estimates. Use the map focus toggle to switch between route and pack. SOS goes to the ride thread. Close your own request when resolved. End ride to archive and clear live fixes. Automatic expiration is 12 hours after planned departure.

## Personal records
Garage, maintenance and journal entries are member-specific. GPS trail recording requires active sharing and separate consent. Stop and export as GeoJSON before leaving. Trails and saved itineraries remain in browser storage after logout until erased or cleared. Use a personal device. Online ride reports show registrations, readiness, planned miles, time and stops. Shared mileage is voluntary and self-reported. Submit in the report and reopen the garage to refresh completed-ride standings. Share HTTPS photo and video links only with permission. Album access is controlled by the external host.

## Integration paths
Spoken alerts use system speech. Voice command is one listening session per tap where supported. BLE connects to standard heart-rate monitors only on supporting browsers. It does not pair audio. Helmet intercom controls, Android Auto and CarPlay require native development and device testing. A native host can listen to dreambook:announcement events for detail.text and dispatch dreambook:command with a detail string of pack status, next stop, repeat or mute. Avoid duplicate playback. No command can send SOS, change roles or enable GPS.

## Upgrade
This archive extends the 2.2.0 ZIP. Compare with any newer live kitchen and admin changes before deployment. Back up D1 and use a staging database first. Apply schema.sql to the correct binding before deploying the Worker and public directory together. Preserve existing routes and secrets. See README.md. Run node test.mjs using Node 24 for isolated database tests. For a disposable local preview run node test.mjs --preview and visit http://127.0.0.1:8855/dreambook.html with 32 lowercase a characters as the demo code. This local preview uses memory only. Do not expose it publicly.

## 3.1 voice and call controls
With Going selected, tap Listen once while parked. Try “ride briefing”, “pack status”, “who is ready”, “gap status”, “next stop”, “ride time”, “tail gunner” or “help status”. Recognition may use network services. Add a personal contact locally and say “call Alex”. Tap Listen for confirmation, say “confirm call”, check the number and tap Open phone dialer. The phone handles all further actions.

For 911 the distinct phrase is “confirm emergency call”. The 20-second window begins at the initial request. A mismatch, timeout, cancellation, or hidden screen clears the request. Use your phone directly in an emergency. Never test against a real emergency line. The ride SOS button only posts to registered riders.

## Optional AXIOM0 bridge
On a dedicated host install the AXIOM0 v0.6 Python environment from https://github.com/therealstablegenius/axiom0 and make axiom0.core importable. Use a separate data directory for this club. Install Ollama and pull llama3.2:3b or specify OLLAMA_MODEL with a downloaded instruction model supporting JSON schema. Start Ollama on loopback port 11434. Supply DREAM_AI_TOKEN from a secret manager (32 or more random characters) to the host and as a matching encrypted Worker secret. Launch python bridge/assistant.py. Configure authenticated HTTPS reverse proxy access only to POST /intent on loopback port 8877 with request size and rate limits. Set Worker variable DREAM_AI_URL to its HTTPS origin. Never expose Ollama or the AXIOM0 database directly. Test a natural language question after opting in.

The bridge verifies SemiSoul history and uses the operator profile and previous topic to classify questions. It receives opted-in question text, not a GPS stream, contact list or audio. The browser supplies answers from recent snapshots. AI classification cannot invoke calls or change ride state. Run node test-call.cjs, node test-ui.cjs, node test.mjs and python bridge/test_bridge.py before deploying. These are simulations.
