execute unless score @s AnimationOldRotationX = @s AnimationRotationX run function luigis_mansion:animations/generic/update_x
execute unless score @s AnimationOldRotationY = @s AnimationRotationY run function luigis_mansion:animations/generic/update_y
execute unless score @s AnimationOldRotationZ = @s AnimationRotationZ run function luigis_mansion:animations/generic/update_z
scoreboard players operation @s AnimationOldRotationX = @s AnimationRotationX
scoreboard players operation @s AnimationOldRotationY = @s AnimationRotationY
scoreboard players operation @s AnimationOldRotationZ = @s AnimationRotationZ
data modify storage luigis_mansion:data rotation set value [0.0f,0.0f,0.0f,1.0f]
execute unless entity @s[scores={AnimationRotationX=0,AnimationRotationY=0,AnimationRotationZ=0}] run function luigis_mansion:animations/generic/calc
data modify entity @s[tag=!2d] transformation.left_rotation set from storage luigis_mansion:data rotation
data modify entity @s[tag=2d] transformation.right_rotation set from storage luigis_mansion:data rotation
data modify entity @s[tag=2d] transformation.scale[2] set value 0.01f
data remove storage luigis_mansion:data rotation
scoreboard players reset #temp Time
scoreboard players reset #w Time
scoreboard players reset #x Time
scoreboard players reset #y Time
scoreboard players reset #z Time