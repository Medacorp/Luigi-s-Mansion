execute if entity @s[scores={AnimationProgress=21}] at @e[tag=biff_atlas_weights,limit=1] run fill ^-1 ^0.5 ^ ^1 ^0.5 ^ minecraft:air
execute if entity @s[scores={AnimationProgress=21..40}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^0.04 ^
execute if entity @s[scores={AnimationProgress=41..50}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^0.06 ^
execute if entity @s[scores={AnimationProgress=46..55}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^0.04 ^-0.02
execute if entity @s[scores={AnimationProgress=66..75}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^0.01 ^-0.01
execute if entity @s[scores={AnimationProgress=76..85}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^-0.01 ^0.01
execute if entity @s[scores={AnimationProgress=86..95}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^0.01 ^-0.01
execute if entity @s[scores={AnimationProgress=96..105}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^-0.01 ^0.01
execute if entity @s[scores={AnimationProgress=106..115}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^0.01 ^-0.01
execute if entity @s[scores={AnimationProgress=116..125}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^-0.01 ^0.01
execute if entity @s[scores={AnimationProgress=126..135}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^-0.04 ^0.02
execute if entity @s[scores={AnimationProgress=136..139}] as @e[tag=biff_atlas_weights,limit=1] at @s run teleport @s ^ ^-0.28 ^
execute if entity @s[scores={AnimationProgress=136..139}] run data modify storage luigis_mansion:data damage set value {method:{namespace:"luigis_mansion",id:"crushed"},amount:0,animation:{namespace:"luigis_mansion",id:"knockback/large"},no_delete:1b}
execute if entity @s[scores={AnimationProgress=136..139}] run data modify storage luigis_mansion:data damage.amount set from entity @s data.damage.weight
execute if entity @s[scores={AnimationProgress=136..139}] run data modify storage luigis_mansion:data damage.attacker set from entity @s UUID
execute if entity @s[scores={AnimationProgress=136..139}] at @e[tag=biff_atlas_weights,limit=1] positioned ^1 ^ ^ as @e[tag=luigi,distance=..0.7] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={AnimationProgress=136..139}] at @e[tag=biff_atlas_weights,limit=1] as @e[tag=luigi,distance=..0.7] run function luigis_mansion:entities/luigi/damage
execute if entity @s[scores={AnimationProgress=136..139}] at @e[tag=biff_atlas_weights,limit=1] positioned ^-1 ^ ^ as @e[tag=luigi,distance=..0.7] run function luigis_mansion:entities/luigi/damage
data remove storage luigis_mansion:data damage
execute if entity @s[scores={AnimationProgress=140}] as @e[tag=biff_atlas_weights,limit=1] run function luigis_mansion:entities/biff_atlas/ai/mansion/normal/move_weights/home