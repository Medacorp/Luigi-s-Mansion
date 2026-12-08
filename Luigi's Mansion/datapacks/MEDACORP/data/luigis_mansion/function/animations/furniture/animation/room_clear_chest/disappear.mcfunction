scoreboard players add @s AnimationProgress 1
scoreboard players add @s[scores={AnimationProgress=10}] AnimationModelModifier 0
execute if entity @s[scores={AnimationProgress=11}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=13}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=15}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=17}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=19}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=21}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=23}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=25}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=27}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players add @s AnimationModelModifier 1
execute if entity @s[scores={AnimationProgress=29}] store result entity @s item.components."minecraft:custom_model_data".floats[1] float 1 run scoreboard players add @s AnimationModelModifier 1
tag @s[scores={AnimationProgress=30}] remove visible
scoreboard players set @s[scores={AnimationProgress=30}] AnimationProgress 0