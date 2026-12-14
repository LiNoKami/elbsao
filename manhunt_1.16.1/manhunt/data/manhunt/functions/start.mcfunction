# run as operator: /function manhunt:start
execute store result score #runners mh_state if entity @a[tag=mh_runner]
execute store result score #hunters mh_state if entity @a[tag=mh_hunter]
execute unless score #runners mh_state matches 1 run tellraw @s ["",{"text":"[Manhunt] ","color":"gold"},{"text":"You need exactly 1 runner.","color":"red"}]
execute unless score #hunters mh_state matches 1.. run tellraw @s ["",{"text":"[Manhunt] ","color":"gold"},{"text":"You need at least 1 hunter.","color":"red"}]
execute if score #runners mh_state matches 1 if score #hunters mh_state matches 1.. run function manhunt:game/begin
