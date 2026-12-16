# Game data: third-party notice

The unit files, force generator, names, random assignment tables, sourcebooks
and universe data in this folder are from **MegaMek**, by **The MegaMek Team**:
https://megamek.org. They are from its data repository as of December 14, 2026
(https://github.com/MegaMek/mm-data, commit 8c51d57221), except the names, which
are from the `data` folder of MegaMek 0.51.00.1.

## Which license covers what

| Source | License | Notice |
| --- | --- | --- |
| MegaMek Data, The MegaMek Team | CC BY-NC-SA 4.0 | `LICENSE-megamek-data.txt`, MegaMek's own `LICENSE.assets`, copied unchanged |
| Metal Titans | the game's own | `verify.bat`, `verify.ps1` and `verify.sh`, written for this game |
| Metal Titans | CC BY-NC-SA 4.0 | `equipment/book_munitions.json`, `equipment/systems.json`, `modes/` and `citations/`, written for this game |

Everything else in this folder is from MegaMek: "MegaMek Data (C) 2025-2026 by The
MegaMek Team is licensed under CC BY-NC-SA 4.0"
(https://creativecommons.org/licenses/by-nc-sa/4.0/).

## Trademarks

MechWarrior, BattleMech, 'Mech and AeroTech are registered trademarks of The
Topps Company, Inc. Catalyst Game Labs and the Catalyst Game Labs logo are
trademarks of InMediaRes Productions, LLC. MechWarrior Copyright Microsoft
Corporation. MegaMek Data was created under Microsoft's "Game Content Usage
Rules" (https://www.xbox.com/en-US/developers/rules) and it is not endorsed by
or affiliated with Microsoft.

## Changes made

| Here | From MegaMek | Change |
| --- | --- | --- |
| `forcegenerator/`, `names/`, `rat/`, `sourcebooks/`, `universe/` | `data/` folders of the same names | none |
| `units/unit_files.zip`, `units/UnitVerifierOptions.xml`, `units/name_changes.txt` | `data/mekfiles/` | none |
| the rest of `equipment/`, and `rules/` | MegaMek's source code | its numbers and names, read out and turned into JSON by `metal-titans-tools/extract_*.py`; each file's `_generated` entry names the tool and the MegaMek version |
| `units/verify.txt` | `data/mekfiles/verify.txt` | its instructions rewritten to run this game's unit verifier instead of MegaMek's |

MegaMek's `mekfiles/MTF_names.txt` and `mekfiles/units.cache` are left out.
