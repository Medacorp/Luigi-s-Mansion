execute if entity @s[scores={ActionTime=-3},tag=left_handed] run fill ^0.7 ^ ^0.9 ^0.7 ^ ^0.9 minecraft:air replace minecraft:light_gray_stained_glass
execute if entity @s[scores={ActionTime=-3},tag=!left_handed] run fill ^-0.7 ^ ^0.9 ^-0.7 ^ ^0.9 minecraft:air replace minecraft:light_gray_stained_glass
scoreboard players add @s ActionTime 1
execute if entity @s[scores={ActionTime=4}] run playsound luigis_mansion:furniture.armor.drop_mace block @a[tag=same_room] ~ ~ ~ 1
execute if entity @s[scores={ActionTime=1..9}] store result entity @s item.components."minecraft:custom_model_data".floats[0] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={ActionTime=10}] store result entity @s item.components."minecraft:custom_model_data".floats[0] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={ActionTime=1..8}] run data modify storage luigis_mansion:data damage set value {method:{namespace:"luigis_mansion",id:"mace"},amount:10,animation:{namespace:"luigis_mansion",id:"knockback/large"},no_delete:1b}
execute if entity @s[scores={ActionTime=1},tag=left_handed] positioned ^0.7 ^3.6 ^0.7 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=2},tag=left_handed] positioned ^0.7 ^3.3 ^1.2 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=3},tag=left_handed] positioned ^0.7 ^2.9 ^1.6 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=4},tag=left_handed] positioned ^0.7 ^2.4 ^1.8 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=5},tag=left_handed] positioned ^0.7 ^1.8 ^1.9 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=6},tag=left_handed] positioned ^0.7 ^1.3 ^1.7 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=7},tag=left_handed] positioned ^0.7 ^0.8 ^1.4 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=8},tag=left_handed] positioned ^0.7 ^0.3 ^0.9 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=8},tag=left_handed] run fill ^0.7 ^ ^0.9 ^0.7 ^ ^0.9 minecraft:light_gray_stained_glass replace minecraft:air
execute if entity @s[scores={ActionTime=8},tag=left_handed] run fill ^0.7 ^ ^0.9 ^0.7 ^ ^0.9 minecraft:light_gray_stained_glass replace minecraft:light
execute if entity @s[scores={ActionTime=1},tag=!left_handed] positioned ^-0.7 ^3.6 ^0.7 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=2},tag=!left_handed] positioned ^-0.7 ^3.3 ^1.2 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=3},tag=!left_handed] positioned ^-0.7 ^2.9 ^1.6 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=4},tag=!left_handed] positioned ^-0.7 ^2.4 ^1.8 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=5},tag=!left_handed] positioned ^-0.7 ^1.8 ^1.9 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=6},tag=!left_handed] positioned ^-0.7 ^1.3 ^1.7 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=7},tag=!left_handed] positioned ^-0.7 ^0.8 ^1.4 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=8},tag=!left_handed] positioned ^-0.7 ^0.3 ^0.9 as @e[tag=luigi,distance=..1] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={ActionTime=8},tag=!left_handed] run fill ^-0.7 ^ ^0.9 ^-0.7 ^ ^0.9 minecraft:light_gray_stained_glass replace minecraft:air
execute if entity @s[scores={ActionTime=8},tag=!left_handed] run fill ^-0.7 ^ ^0.9 ^-0.7 ^ ^0.9 minecraft:light_gray_stained_glass replace minecraft:light
execute if entity @s[scores={ActionTime=1..8}] run data remove storage luigis_mansion:data damage
scoreboard players set @s[scores={ActionTime=10}] ActionTime -2