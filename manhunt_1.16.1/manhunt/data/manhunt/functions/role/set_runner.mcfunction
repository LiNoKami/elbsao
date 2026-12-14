# only one runner: previous runner loses the role
tag @s add mh_self
execute as @a[tag=mh_runner,tag=!mh_self] run tellraw @a ["",{"text":"[Manhunt] ","color":"gold"},{"selector":"@s"},{"text":" is no longer the runner.","color":"gray"}]
tag @a remove mh_runner
tag @s remove mh_self
tag @s remove mh_hunter
tag @s add mh_runner
tellraw @a ["",{"text":"[Manhunt] ","color":"gold"},{"selector":"@s"},{"text":" is now the ","color":"gray"},{"text":"Runner","color":"green"}]
