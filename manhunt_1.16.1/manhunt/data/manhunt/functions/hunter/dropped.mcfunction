# hunter pressed Q on the compass -> show coordinates, give compass back
scoreboard players set @s mh_drop 0
kill @e[type=item,distance=..8,nbt={Item:{tag:{mh_compass:1b}}}]
function manhunt:hunter/show_coords
scoreboard players set @s mh_ld -1
function manhunt:hunter/update
