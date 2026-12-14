# Manhunt data pack – Minecraft Java 1.16.1 (self-hosted server)

## 1. New round with your own seeds
1. Stop the server.
2. Copy this whole folder into the server folder (next to `server.properties`).
3. Run `new_round.bat` on Windows or `./new_round.sh` on Linux.
   - **Overworld seed:** written to `server.properties` (`level-seed`). Text or numbers work.
   - **Nether seed:** written into the data pack as a dimension override (`the_nether.json`). Text is converted the same way Minecraft converts it. Leave it empty to use the normal nether (same seed as the overworld).
   - The script deletes the old world, then copies the data pack to `world/datapacks/`.
4. Start the server. The world is generated with both seeds.

> The data pack must already be in `world/datapacks` when the world is **created**. Otherwise the nether seed has no effect. The script takes care of this.

Manual alternative: set `level-seed` in `server.properties` and add
`manhunt/data/minecraft/dimension/the_nether.json` (see the script for the content).

## 2. Choose roles (before the start)
- Every player can click **[Choose role]** in chat, or type `/trigger mh_role set 4`. Then click on Hunter, Runner or Spectator.
  - `/trigger mh_role set 1` = Hunter, `2` = Runner, `3` = Spectator
- As an operator you can also set roles for other players: `/tag <name> add mh_hunter` or `/tag <name> add mh_runner`
- There can only be 1 runner and any number of hunters. Roles are locked during a round.

## 3. Play (operator commands)
| Command | Effect |
|---|---|
| `/function manhunt:start` | Starts the round: clears inventories, heals players, hunters spawn at the runner, players without a role become spectators |
| `/function manhunt:stop` | Ends the round and removes the compasses |
| `/function manhunt:uninstall` | Removes everything (scoreboards, helper block) |

## 4. The tracking compass
- Every hunter always has a **Runner Tracker**. If it is lost, it comes back. It is destroyed when dropped or on death, and other players cannot keep it.
- It points to the runner's current position. It updates once per second, and only when the runner has moved.
- **Press Q (drop) while holding the compass** to see the coordinates in chat. The compass comes straight back to your hand.
- **Different dimensions:** the compass points to the runner's **last position in your current dimension**. If the runner was never there, it shows *no signal* and the needle spins.

## 5. Settings
- Update interval in ticks (default 20 = 1 s): `/scoreboard players set #interval mh_cfg 10`

## Notes
- The pack uses a shulker box at **0 0 0** in the overworld (bedrock layer) to build the compass. That chunk stays force-loaded. Don't break the box. It will be placed again automatically.
- Right-clicking a compass can't be detected in vanilla 1.16.1, so the "click" is the Q key.
- Custom nether seed: terrain and biomes come from the nether seed. Fortress/bastion **positions** are most likely still based on the world seed (this is how 1.16 places structures).
