summon minecraft:item_display ~ ~ ~ {CustomName:{type:"translatable",translate:"luigis_mansion:furniture.wardrobe"},data:{entity:{namespace:"luigis_mansion",id:"furniture"},furniture_type:"generic",open_animation:{namespace:"luigis_mansion",id:"wardrobe"}},item_display:"head",item:{id:"minecraft:diamond_pickaxe",count:1,components:{"minecraft:item_model":"3ds_remake:furniture/wardrobe","minecraft:custom_model_data":{flags:[0b],floats:[0f,0f]},"minecraft:custom_data":{model_data:{default:{components:{"minecraft:custom_model_data":{floats:[0f,0f]}}},open:{components:{"minecraft:custom_model_data":{floats:[10f,0f]}}}},mirror:{components:{"minecraft:custom_model_data":{flags:[1b]}}}}}},Tags:["furniture","immobile","standing_furniture","this_entity"]}
teleport @e[tag=this_entity,limit=1] ~ ~ ~ ~ ~
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeLeft 22
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeUp 33
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeForward 12
scoreboard players set @e[tag=this_entity,limit=1] FurnitureDustUp 16
scoreboard players set @e[tag=this_entity,limit=1] FurnitureContentUp 16
scoreboard players set @e[tag=this_entity,limit=1] FurnitureContentForward 6
function luigis_mansion:spawn_furniture/setup/default
tag @e[tag=this_entity,limit=1] remove this_entity
data remove storage luigis_mansion:data furniture