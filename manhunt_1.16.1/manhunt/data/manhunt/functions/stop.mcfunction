# run as operator: /function manhunt:stop
scoreboard players set #running mh_state 0
clear @a minecraft:compass{mh_compass:1b}
kill @e[type=item,nbt={Item:{tag:{mh_compass:1b}}}]
tellraw @a ["",{"text":"[Manhunt] ","color":"gold"},{"text":"Round stopped.","color":"gray"}]
