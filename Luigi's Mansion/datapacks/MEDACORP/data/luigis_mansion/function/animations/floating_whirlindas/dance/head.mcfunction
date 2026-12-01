scoreboard players add @s AnimationProgress 1
scoreboard players add @s[scores={AnimationProgress=1..5}] AnimationRotationX 10
scoreboard players remove @s[scores={AnimationProgress=6..15}] AnimationRotationX 10
scoreboard players add @s[scores={AnimationProgress=16..25}] AnimationRotationX 10
scoreboard players remove @s[scores={AnimationProgress=26..35}] AnimationRotationX 10
scoreboard players add @s[scores={AnimationProgress=36..40}] AnimationRotationX 10
scoreboard players set @s[scores={AnimationProgress=40..}] AnimationProgress 20