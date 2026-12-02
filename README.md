# Guilty Gear Xrd REV 2 AHK

Character scripts for Guilty Gear Xrd REV 2 will be added one at a time and tested in-game before expanding the roster.

## Keyboard Controls

| GGXrd control | Keyboard key |
|---|---|
| Movement | Arrow keys |
| Punch (P) | `J` |
| Kick (K) | `U` |
| Slash (S) | `I` |
| Heavy Slash (H) | `O` |
| Dust (D) | `L` |
| Taunt | `M` |
| SP | `P` |
| PKS | `K` |
| HS+D | `N` |

## Numpad Direction Notation

The move commands use standard numpad directional notation:

```text
7 8 9    up-back, up, up-forward
4 5 6    back, neutral, forward
1 2 3    down-back, down, down-forward
```

The numpad keys listed in the character script are AHK triggers. The script sends arrow directions and the configured attack keys to the game.

## Sol Badguy

The first character script is [Sol Badguy, left position](Left%20Position/GGXRD-R2%20Sol%20Badguy.ahk), based on [Dustloop's Sol page](https://www.dustloop.com/w/GGXRD-R2/Sol_Badguy).

It covers Special Moves, Overdrives, and Instant Kill. It excludes Normal Moves, Universal Mechanics, and throws, including Wild Throw. P.B.B. is omitted because Dustloop classifies it as an air throw.

For moves marked `Air OK`, the script binds the ground version. It includes the dedicated jumping special Break (`j.214K`). Other air variants of Air-OK moves are not duplicated.

### Hotkeys

| Hotkey | Move |
|---|---|
| `Numpad1` | Gun Flame `236P` |
| `Numpad2` | Gun Flame Feint `214P` |
| `Numpad3` | Volcanic Viper `623S` (first listed S/H option; ground) |
| `Shift+Numpad3` | Knockdown `214K` follow-up after Volcanic Viper |
| `Numpad4` | Bandit Revolver `236K` (ground) |
| `Numpad5` | Bandit Bringer `236[K]` (held K) |
| `Numpad6` | Riot Stamp `214K` |
| `Numpad7` | Break `j.214K` (script starts a neutral jump) |
| `Numpad8` | Ground Viper `214S` |
| `Numpad9` | Fafnir `41236H` |
| `NumpadEnter` | Tyrant Rave ver. beta `632146H` |
| `NumpadAdd` | Dragon Install `214214H` (ground activation) |
| `NumpadSub` | DI Tyrant Rave ver. beta `632146H` (requires Dragon Install) |
| `Numpad0` | Activate Instant Kill Mode with `P+K+S+H` while grounded and neutral |
| `NumpadDot` | Branding Breach `236236H` after Instant Kill Mode |

Base Special Moves follow Dustloop's move-list order on `Numpad1`-`Numpad9`; the conditional Knockdown follow-up uses `Shift+Numpad3` with Volcanic Viper. Overdrives use `NumpadEnter`, `NumpadAdd`, `NumpadSub`, `NumpadMult`, and `NumpadDiv` in move-list order. Instant Kill Mode and the IK attack use `Numpad0` and `NumpadDot`. `F6`-`F12` remain available as left-position finisher overflow slots for characters that need more bindings. Right-position scripts can use the keyboard's opposite-side layout when added later.

### Dragon Install Variants

Several Special Moves use the same command during Dragon Install but receive enhanced DI versions: Gun Flame, Volcanic Viper, Bandit Revolver, Bandit Bringer, Riot Stamp, Break, Ground Viper, and Fafnir. Use their existing hotkeys while DI is active; the script does not add duplicate triggers.

### Testing Notes

- Bandit Bringer requires holding K. The initial script holds the mapped `U` key for 300 ms; adjust after testing if needed.
- Ground Viper requires rapid directional/button mashing to extend its distance and hit count. Its hotkey sends the initial `214S` only, so mash during the move.
- The Break hotkey starts a neutral jump and waits 100 ms before sending `214K`; tune the wait if the input is too early or late.
- Instant Kill uses two common keys: press `Numpad0` to enter IK Mode, then `NumpadDot` for Branding Breach. IK Mode requires a grounded, neutral state; the attack requires the proper match conditions.

The initial Sol script should be tested in-game before creating another character file or adding a right-position mirror.
