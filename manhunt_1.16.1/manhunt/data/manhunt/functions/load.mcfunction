# Manhunt 1.16.1 - setup
scoreboard objectives add mh_role trigger
scoreboard objectives add mh_drop minecraft.dropped:minecraft.compass
scoreboard objectives add mh_state dummy
scoreboard objectives add mh_cfg dummy
scoreboard objectives add mh_pos dummy
scoreboard objectives add mh_tmp dummy
scoreboard objectives add mh_ld dummy
scoreboard objectives add mh_ls dummy
scoreboard objectives add mh_lx dummy
scoreboard objectives add mh_ly dummy
scoreboard objectives add mh_lz dummy
execute unless score #interval mh_cfg matches 1.. run scoreboard players set #interval mh_cfg 20
execute unless score #running mh_state matches 0..1 run scoreboard players set #running mh_state 0
# helper container for building the compass (bedrock layer at 0 0 0)
execute in minecraft:overworld run forceload add 0 0
tellraw @a ["",{"text":"[Manhunt] ","color":"gold"},{"text":"Data pack loaded. ","color":"gray"},{"text":"[Choose role]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mh_role set 4"}}]
