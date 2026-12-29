# Game Development Profile

Load this module for digital games, serious games, simulations with game loops, or interactive entertainment. Combine it with other profiles only when the project also has substantial non-game product concerns.

## Discovery dimensions
- Genre and core player fantasy; the repeatable core loop and intended session length.
- Target devices, operating systems, input methods, screen sizes, and performance floor.
- Single-player or multiplayer; online requirements, latency sensitivity, accounts, and persistence.
- 2D/3D scope, art direction, asset pipeline, content volume, and localization.
- Monetization, distribution, modding, accessibility, and save/progression expectations—only when relevant.

## Domain risks
- Feature accumulation that weakens the core loop or delays playable validation.
- Frame-time, memory, loading, asset-size, and low-end-device constraints.
- Save compatibility, progression exploits, deterministic or network-state bugs.
- Asset/audio licensing and provenance; do not assume generated or sourced assets are cleared for use.

## Common capabilities (conditional)
Input mapping, save/load, settings, audio, localization, achievements, analytics, accounts, matchmaking, multiplayer synchronization, mod support, and content updates. Do not add these by default.

## Quality checks
- Validate the core loop and state transitions with representative play sessions.
- Test pause/resume, save/load, restart, failure/retry, and progression boundaries.
- Check controls, feedback, readability, accessibility, and responsive layouts on target devices.
- Profile representative scenes on the minimum target hardware; report measured results, not guesses.
- Verify asset provenance and package/build behavior.

## Technology families
Consider game engines/frameworks, rendering technologies, scripting languages, and platform-specific packaging only after target devices, game complexity, team skills, and performance needs are understood. A web-based 2D game may have different constraints from a 3D console title; do not prescribe one engine for all games.
