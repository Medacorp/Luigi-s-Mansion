summon minecraft:item_display ~ ~ ~ {CustomName:{type:"translatable",translate:"luigis_mansion:furniture.room_clear_chest"},Tags:["furniture","room_clear_chest","immobile","standing_furniture","this_entity"],data:{entity:{namespace:"luigis_mansion",id:"furniture"},furniture_type:"room_clear_chest",interact_animation:{namespace:"luigis_mansion",id:"search/hump"},open_animation:{namespace:"luigis_mansion",id:"room_clear_chest"}},item_display:"head",item:{id:"minecraft:diamond_pickaxe",count:1,components:{"minecraft:item_model":"e3_demo:furniture/room_clear_chest","minecraft:custom_model_data":{floats:[0f,10f]},"minecraft:custom_data":{model_data:{default:{components:{"minecraft:custom_model_data":{floats:[0f,10f]}}},open:{components:{"minecraft:custom_model_data":{floats:[4f,10f]}}}}}}}}
teleport @e[tag=this_entity,limit=1] ~ ~ ~ ~ ~
execute if score #3ds_remake Loaded matches 1.. run data modify entity @e[tag=this_entity,limit=1] data.interact_animation set value {namespace:"3ds_remake",id:"search/chest"}
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeWidth 12
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeHeight 9
scoreboard players set @e[tag=this_entity,limit=1] FurnitureDustUp 7
scoreboard players set @e[tag=this_entity,limit=1] FurnitureContentUp 7
scoreboard players set @e[tag=this_entity,limit=1] FurnitureGhostUp 7
scoreboard players set @e[tag=this_entity,limit=1] FurnitureShake 20
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSearch 40
function luigis_mansion:spawn_furniture/setup/default
tag @e[tag=this_entity,limit=1] remove this_entity
data remove storage luigis_mansion:data furniture