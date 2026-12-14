execute store result score #cnt mh_tmp run clear @s minecraft:compass{mh_compass:1b} 0
# skip if the hunter already holds an up-to-date compass (avoids hand flicker)
scoreboard players set #same mh_tmp 0
execute if score #cnt mh_tmp matches 1 if score #dim mh_tmp = @s mh_ld if score #ts mh_tmp = @s mh_ls if score #tx mh_tmp = @s mh_lx if score #ty mh_tmp = @s mh_ly if score #tz mh_tmp = @s mh_lz run scoreboard players set #same mh_tmp 1
execute if score #same mh_tmp matches 0 run function manhunt:hunter/build
