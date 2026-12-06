# Games

## Night Heroes (`index.html`)

An original night-time hero game for a 5-year-old, played on a phone. No reading needed: everything is spoken.

- **Start:** tap the Brazil flag (Português) or US flag (English). The voice speaks that language for the whole session.
- **Pick a hero:** Swift Fox / Raposa Veloz, Moon Bat / Morcego da Lua, Mighty Bear / Urso Fortão, then the green button.
- **Missions:** catch 15 falling stars (tap), rescue 3 lost toys (drag the hero to the toy, then home), pop 15 bubbles from Grumpy Cloud (tap).
- No fail states, no timers, no ads, no links, no network calls. Progress (language, hero, finished missions) is saved only on the phone.

### Play it
Serve the folder over HTTPS (GitHub Pages works), open it on the phone, then *Add to Home Screen*. After the first load it works offline (`sw.js`).

### Tweak
- Child's name: `NAME` at the top of the script in `index.html`.
- Mission length: `GOAL_STARS`, `GOAL_BUBBLES`.
- Voice lines: the `T` object (`en`, `pt`).
- After changing files, bump `VERSION` in `sw.js` so installed copies update.

### Voice quality
Uses the phone's built-in text-to-speech (Web Speech API). iPhones use the system pt-BR / en-US voice; Android uses Google TTS. If the phone is on silent (iPhone ringer switch), sound effects are muted.
