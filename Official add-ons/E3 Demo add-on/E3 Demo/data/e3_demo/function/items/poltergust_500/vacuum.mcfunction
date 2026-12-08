function luigis_mansion:items/poltergust_3000/effect_on_block/vacuum
execute positioned ^ ^0.5 ^ run function luigis_mansion:items/poltergust_3000/effect_on_block/vacuum
execute positioned ^ ^-0.5 ^ run function luigis_mansion:items/poltergust_3000/effect_on_block/vacuum
execute positioned ^0.5 ^ ^ run function luigis_mansion:items/poltergust_3000/effect_on_block/vacuum
execute positioned ^-0.5 ^ ^ run function luigis_mansion:items/poltergust_3000/effect_on_block/vacuum
teleport @e[tag=interact,limit=1] ~ ~ ~ ~-180 ~
execute as @e[tag=interact,limit=1] store result entity @s Rotation[1] float -1 run data get entity @s Rotation[1]
execute store result score #interact PositionX run data get entity @e[tag=interact,limit=1] Pos[0] 10
execute store result score #interact PositionY run data get entity @e[tag=interact,limit=1] Pos[1] 10
execute store result score #interact PositionZ run data get entity @e[tag=interact,limit=1] Pos[2] 10
execute as @e[tag=same_room,tag=!model_piece,tag=affected_by_vacuum,tag=!hit_by_poltergust,tag=!out_of_poltergust_range,tag=!no_ai,tag=!interaction_blocked] at @s run function luigis_mansion:items/poltergust_3000/effect_on_entity/root_vacuum