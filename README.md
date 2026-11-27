# Staff12 v0.0.1

Admin panel for your own Roblox Studio experience. Independent implementation; not an Infinite Yield fork or executor script.

## Installation
1. Open `source`. Copy only SECTION A into a Script in ServerScriptService.
2. Copy only SECTION B into a LocalScript in StarterPlayer > StarterPlayerScripts.
3. In SECTION A, configure ADMINS with trusted numeric user IDs (e.g. `[123456] = true`). The individual game owner and Studio test users already have access.
4. Test using Play in Roblox Studio. RightShift toggles the bottom-right panel. Type a command and press Enter. Prefix `;` is optional.

The server creates Staff12AdminCommand. The client waits up to 10 seconds, then reports missing installation instead of waiting forever. Do not run the combined file as one script or via loadstring.

## Commands (28)
- Movement: speed, jump, sit, stand, freeze, unfreeze, resetstats
- Effects: fire, sparkles, glow, smoke, shield, unshield, cleareffects
- Character: heal, fullhealth, respawn
- Camera: fov, resetfov
- Emotes: dance, dance2, dance3, wave, cheer, laugh, point, stopanim
- Help: help

Commands apply to the administrator's own character. Emotes depend on avatar support. Type a partial command to see suggestions. Not runtime-tested in Studio.

## GitHub
Upload the four files in this directory to your repository root. MIT license selected for this independent implementation.
