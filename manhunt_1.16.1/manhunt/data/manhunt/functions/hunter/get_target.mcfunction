# hunter's dimension -> target = runner's last position in that dimension
scoreboard players set #dim mh_tmp 0
execute if predicate manhunt:in_nether run scoreboard players set #dim mh_tmp 1
execute if predicate manhunt:in_end run scoreboard players set #dim mh_tmp 2
execute if score #dim mh_tmp matches 0 run scoreboard players operation #ts mh_tmp = #s0 mh_pos
execute if score #dim mh_tmp matches 0 run scoreboard players operation #tx mh_tmp = #x0 mh_pos
execute if score #dim mh_tmp matches 0 run scoreboard players operation #ty mh_tmp = #y0 mh_pos
execute if score #dim mh_tmp matches 0 run scoreboard players operation #tz mh_tmp = #z0 mh_pos
execute if score #dim mh_tmp matches 1 run scoreboard players operation #ts mh_tmp = #s1 mh_pos
execute if score #dim mh_tmp matches 1 run scoreboard players operation #tx mh_tmp = #x1 mh_pos
execute if score #dim mh_tmp matches 1 run scoreboard players operation #ty mh_tmp = #y1 mh_pos
execute if score #dim mh_tmp matches 1 run scoreboard players operation #tz mh_tmp = #z1 mh_pos
execute if score #dim mh_tmp matches 2 run scoreboard players operation #ts mh_tmp = #s2 mh_pos
execute if score #dim mh_tmp matches 2 run scoreboard players operation #tx mh_tmp = #x2 mh_pos
execute if score #dim mh_tmp matches 2 run scoreboard players operation #ty mh_tmp = #y2 mh_pos
execute if score #dim mh_tmp matches 2 run scoreboard players operation #tz mh_tmp = #z2 mh_pos
