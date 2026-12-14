scoreboard players enable @a mh_role
execute as @a[scores={mh_role=1..}] run function manhunt:role/pick
execute if score #running mh_state matches 1 run function manhunt:game/tick
