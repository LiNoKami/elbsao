execute as @a[tag=mh_runner,limit=1] at @s run function manhunt:track/runner
execute as @a[tag=mh_hunter,scores={mh_drop=1..}] at @s run function manhunt:hunter/dropped
scoreboard players add #timer mh_state 1
execute if score #timer mh_state >= #interval mh_cfg run function manhunt:game/second
