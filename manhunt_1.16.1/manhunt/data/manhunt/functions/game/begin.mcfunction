scoreboard players set #running mh_state 1
scoreboard players set #s0 mh_pos 0
scoreboard players set #s1 mh_pos 0
scoreboard players set #s2 mh_pos 0
scoreboard players set #rdim mh_pos -1
scoreboard players set @a mh_drop 0
scoreboard players set @a mh_ld -1
# reset players
clear @a[tag=mh_hunter]
clear @a[tag=mh_runner]
gamemode survival @a[tag=mh_hunter]
gamemode survival @a[tag=mh_runner]
gamemode spectator @a[tag=!mh_hunter,tag=!mh_runner]
effect clear @a
effect give @a minecraft:instant_health 1 10 true
effect give @a minecraft:saturation 1 10 true
experience set @a 0 levels
experience set @a 0 points
tp @a[tag=mh_hunter] @a[tag=mh_runner,limit=1]
time set 0
weather clear
# give compasses on the next tick
scoreboard players operation #timer mh_state = #interval mh_cfg
title @a title {"text":"MANHUNT","color":"gold"}
title @a subtitle ["",{"selector":"@a[tag=mh_runner]","color":"green"},{"text":" is being hunted","color":"gray"}]
