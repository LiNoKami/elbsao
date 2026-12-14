execute if predicate manhunt:in_overworld run scoreboard players set #rdim mh_pos 0
execute if predicate manhunt:in_nether run scoreboard players set #rdim mh_pos 1
execute if predicate manhunt:in_end run scoreboard players set #rdim mh_pos 2
execute if score #rdim mh_pos matches 0 run function manhunt:track/save0
execute if score #rdim mh_pos matches 1 run function manhunt:track/save1
execute if score #rdim mh_pos matches 2 run function manhunt:track/save2
