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

## Star Road / Estrada das Estrelas (`racer/`)

An original endless-road racer for a 5-year-old: a 2½-minute drive that goes from day to night. No reading, no fail states.

- **Start:** tap the Brazil flag (Português) or US flag (English).
- **Pick a country:** France (lavender fields, a lattice iron tower, snow then fog), Saudi Arabia (dunes, palms, camels, modern towers, a dusty wind), Brazil (beach, toucans, round granite hills, a rain shower). Then the green button.
- **Pick a car:** race car, monster truck, or the fox hero car (a nod to Night Heroes).
- **Christmas edition:** Santa's race car, a reindeer monster truck and a fox elf car; traffic wears wreaths and antlers; candy-cane lamps and decorated trees line the road.
- **Drive:** the car speeds up by itself. Hold the left or right side of the screen to steer. Santa's presents fell on the road: driving over one collects it (the counter top right). Every 6 presents gives a few seconds of Christmas-magic turbo. Bumping a car is just a funny wobble.
- **Finish:** a checkered gate, then a winner's podium: his car lands on the top step under a trophy, with his name, two other cars on 2nd and 3rd, fireworks and a cheering crowd. Then Santa walks in, thanks him for finding the presents and gives him one: tapping it opens a golden copy of his car.
- **Music:** traditional Christmas carols (public domain), synthesised live: Deck the Halls on the menus, Jingle Bells while driving, We Wish You a Merry Christmas on the podium and with Santa. They go quieter while the voice talks and follow the sound button.
- Same rules as Night Heroes: no ads, no links, no network calls; settings are saved only on the phone.

### Tweak
In `racer/index.html`: `NAME`, `DRIVE_SECONDS`, `STAR_GOAL`, voice lines in `T`, each country's day-to-night story in `COUNTRIES[..].stages`. Bump `VERSION` in `racer/sw.js` after changes.
