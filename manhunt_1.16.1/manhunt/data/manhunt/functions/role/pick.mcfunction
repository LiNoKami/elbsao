execute if score #running mh_state matches 1 if score @s mh_role matches 1..3 run tellraw @s ["",{"text":"[Manhunt] ","color":"gold"},{"text":"Roles are locked during a round.","color":"red"}]
execute if score #running mh_state matches 0 if score @s mh_role matches 1 run function manhunt:role/set_hunter
execute if score #running mh_state matches 0 if score @s mh_role matches 2 run function manhunt:role/set_runner
execute if score #running mh_state matches 0 if score @s mh_role matches 3 run function manhunt:role/set_none
execute if score @s mh_role matches 4 run function manhunt:menu
scoreboard players set @s mh_role 0
