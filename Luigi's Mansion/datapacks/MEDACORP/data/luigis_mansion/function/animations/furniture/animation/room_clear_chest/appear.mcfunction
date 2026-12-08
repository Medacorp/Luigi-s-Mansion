scoreboard players add @s AnimationProgress 1
scoreboard players set @s[scores={AnimationProgress=10}] AnimationModelModifier 10
execute if entity @s[scores={AnimationProgress=10},tag=!no_camera_focus,tag=!open] run data modify storage luigis_mansion:data dialogs append value {name:{namespace:"luigis_mansion",id:"room_clear_chest_spawns"},progress:0,room:0,scanned_entity:[I;]}
execute if entity @s[scores={AnimationProgress=10},tag=!no_camera_focus,tag=!open] store result storage luigis_mansion:data dialogs[-1].room int 1 run scoreboard players get @s Room
execute if entity @s[scores={AnimationProgress=10},tag=!no_camera_focus,tag=!open] run data modify storage luigis_mansion:data dialogs[-1].scanned_entity set from entity @s UUID
execute if entity @s[scores={AnimationProgress=11}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=13}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=15}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=17}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=19}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=21}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=23}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=25}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=27}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=29}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players remove @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=12},tag=!no_appear_sound,tag=!open] run playsound luigis_mansion:furniture.room_clear_chest.spawn block @a[tag=same_room] ~ ~ ~ 1
tag @s[scores={AnimationProgress=30}] add visible
scoreboard players set @s[scores={AnimationProgress=30}] AnimationProgress 0