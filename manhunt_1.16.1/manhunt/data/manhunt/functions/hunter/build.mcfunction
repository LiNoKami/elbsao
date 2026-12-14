# executed in the overworld; builds the compass inside the shulker box at 0 0 0
execute unless block 0 0 0 minecraft:shulker_box run setblock 0 0 0 minecraft:shulker_box
data modify block 0 0 0 Items set value [{Slot:0b,id:"minecraft:compass",Count:1b,tag:{mh_compass:1b,LodestoneTracked:0b,LodestoneDimension:"minecraft:overworld",LodestonePos:{X:0,Y:0,Z:0},display:{Name:'{"text":"Runner Tracker","color":"gold","italic":false}',Lore:['{"text":"Press Q to show coordinates","color":"gray","italic":false}']}}}]
execute if score #dim mh_tmp matches 1 run data modify block 0 0 0 Items[0].tag.LodestoneDimension set value "minecraft:the_nether"
execute if score #dim mh_tmp matches 2 run data modify block 0 0 0 Items[0].tag.LodestoneDimension set value "minecraft:the_end"
execute if score #ts mh_tmp matches 1 store result block 0 0 0 Items[0].tag.LodestonePos.X int 1 run scoreboard players get #tx mh_tmp
execute if score #ts mh_tmp matches 1 store result block 0 0 0 Items[0].tag.LodestonePos.Y int 1 run scoreboard players get #ty mh_tmp
execute if score #ts mh_tmp matches 1 store result block 0 0 0 Items[0].tag.LodestonePos.Z int 1 run scoreboard players get #tz mh_tmp
# no known position in this dimension -> needle spins
execute if score #ts mh_tmp matches 0 run data remove block 0 0 0 Items[0].tag.LodestonePos
execute if score #ts mh_tmp matches 0 run data modify block 0 0 0 Items[0].tag.display.Name set value '{"text":"Runner Tracker (no signal)","color":"gray","italic":false}'
# more than one compass -> remove all, give a fresh one
execute if score #cnt mh_tmp matches 2.. run clear @s minecraft:compass{mh_compass:1b}
execute if score #cnt mh_tmp matches 2.. run scoreboard players set #cnt mh_tmp 0
function manhunt:hunter/place
scoreboard players operation @s mh_ld = #dim mh_tmp
scoreboard players operation @s mh_ls = #ts mh_tmp
scoreboard players operation @s mh_lx = #tx mh_tmp
scoreboard players operation @s mh_ly = #ty mh_tmp
scoreboard players operation @s mh_lz = #tz mh_tmp
