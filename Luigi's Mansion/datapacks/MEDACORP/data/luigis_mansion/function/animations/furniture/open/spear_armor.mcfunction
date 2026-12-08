scoreboard players add @s ActionTime 1
execute if entity @s[scores={ActionTime=6}] run playsound luigis_mansion:furniture.armor.spear block @a[tag=same_room] ~ ~ ~ 1
execute if entity @s[scores={ActionTime=1..3}] store result entity @s item.components."minecraft:custom_model_data".floats[0] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={ActionTime=4..6}] store result entity @s item.components."minecraft:custom_model_data".floats[0] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={ActionTime=7}] store result entity @s item.components."minecraft:custom_model_data".floats[0] float 1 run scoreboard players set @s AnimationModelModifier 4
execute if entity @s[scores={ActionTime=8..10}] store result entity @s item.components."minecraft:custom_model_data".floats[0] float 1 run scoreboard players add @s AnimationModelModifier 1
scoreboard players set @s[scores={ActionTime=10}] ActionTime -1