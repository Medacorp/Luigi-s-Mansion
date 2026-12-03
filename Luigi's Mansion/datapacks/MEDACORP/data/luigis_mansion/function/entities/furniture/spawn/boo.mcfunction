summon minecraft:marker ~ ~ ~ {Tags:["temp","remove_from_existence"]}
execute store result entity @e[tag=temp,limit=1] Pos[1] double 0.1 run scoreboard players get @s PositionY
scoreboard players operation #temp Time = @s FurnitureGhostLeft
scoreboard players operation #temp2 Time = @s FurnitureGhostUp
scoreboard players operation #temp3 Time = @s FurnitureGhostForward
execute as @e[tag=temp,limit=1] positioned as @s run function luigis_mansion:entities/furniture/spawn/move
scoreboard players reset #temp Time
scoreboard players reset #temp2 Time
scoreboard players reset #temp3 Time
tag @e[distance=..0.1,tag=hidden_boo,tag=caught_by_boo_radar,tag=!dark_room] add spawn
execute as @e[distance=..0.1,tag=hidden_boo,tag=caught_by_boo_radar,tag=!dark_room] positioned as @e[tag=temp,limit=1] run teleport @s ~ ~ ~
kill @e[tag=temp]