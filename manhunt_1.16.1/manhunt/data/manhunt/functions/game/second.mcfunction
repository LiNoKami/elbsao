scoreboard players set #timer mh_state 0
execute in minecraft:overworld unless block 0 0 0 minecraft:shulker_box run setblock 0 0 0 minecraft:shulker_box
# compass can't leave the hunters
kill @e[type=item,nbt={Item:{tag:{mh_compass:1b}}}]
clear @a[tag=!mh_hunter] minecraft:compass{mh_compass:1b}
execute as @a[tag=mh_hunter] at @s run function manhunt:hunter/update
