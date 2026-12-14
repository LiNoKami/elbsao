function manhunt:stop
execute in minecraft:overworld run setblock 0 0 0 minecraft:bedrock
execute in minecraft:overworld run forceload remove 0 0
scoreboard objectives remove mh_role
scoreboard objectives remove mh_drop
scoreboard objectives remove mh_state
scoreboard objectives remove mh_cfg
scoreboard objectives remove mh_pos
scoreboard objectives remove mh_tmp
scoreboard objectives remove mh_ld
scoreboard objectives remove mh_ls
scoreboard objectives remove mh_lx
scoreboard objectives remove mh_ly
scoreboard objectives remove mh_lz
tag @a remove mh_hunter
tag @a remove mh_runner
tellraw @s ["",{"text":"[Manhunt] ","color":"gold"},{"text":"Uninstalled. Now run /datapack disable \"file/manhunt\"","color":"gray"}]
