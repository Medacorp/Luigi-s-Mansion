summon minecraft:item_display ~ ~ ~ {CustomName:{type:"translatable",translate:"luigis_mansion:furniture.giant_cabinet"},data:{entity:{namespace:"luigis_mansion",id:"furniture"},furniture_type:"empty"},item_display:"head",item:{id:"minecraft:diamond_pickaxe",count:1,components:{"minecraft:item_model":"luigis_mansion:furniture/giant_cabinet","minecraft:custom_model_data":{flags:[0b]}}},Tags:["furniture","no_ai","freeze_animation","standing_furniture","this_entity"]}
teleport @e[tag=this_entity,limit=1] ~ ~ ~ ~ ~
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeLeft 46
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeUp 46
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeForward 8
scoreboard players set @e[tag=this_entity,limit=1] FurnitureDustUp 16
scoreboard players set @e[tag=this_entity,limit=1] FurnitureDustForward 4
scoreboard players set @e[tag=this_entity,limit=1] FurnitureContentUp 16
scoreboard players set @e[tag=this_entity,limit=1] FurnitureContentForward 4
scoreboard players set @e[tag=this_entity,limit=1] FurnitureGhostForward 4
scoreboard players set @e[tag=this_entity,limit=1] FurnitureLightLeft 0
scoreboard players set @e[tag=this_entity,limit=1] FurnitureLightUp -8
scoreboard players set @e[tag=this_entity,limit=1] FurnitureLightForward 0
scoreboard players set @e[tag=this_entity,limit=1] FurnitureLightStrength 15
function luigis_mansion:spawn_furniture/setup/transformation
function luigis_mansion:spawn_furniture/setup/room
function luigis_mansion:spawn_furniture/setup/tags
function luigis_mansion:spawn_furniture/setup/position
function luigis_mansion:spawn_furniture/setup/optimize_entity_search
function luigis_mansion:spawn_furniture/setup/static
tag @e[tag=this_entity,limit=1] remove this_entity

summon minecraft:item_display ~ ~1.625 ~ {CustomName:{type:"translatable",translate:"luigis_mansion:furniture.giant_cabinet"},data:{entity:{namespace:"luigis_mansion",id:"furniture"},furniture_type:"generic",open_animation:{namespace:"luigis_mansion",id:"giant_cabinet"}},item_display:"head",item:{id:"minecraft:diamond_pickaxe",count:1,components:{"minecraft:item_model":"luigis_mansion:furniture/giant_cabinet","minecraft:custom_model_data":{flags:[1b],floats:[0f]},"minecraft:custom_data":{model_data:{default:{components:{"minecraft:custom_model_data":{floats:[0f]}}},open:{components:{"minecraft:custom_model_data":{floats:[5f]}}}}}}},Tags:["furniture","this_entity"]}
teleport @e[tag=this_entity,limit=1] ~ ~1.625 ~ ~ ~
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeLeft 42
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeUp 6
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeForward 8
scoreboard players set @e[tag=this_entity,limit=1] FurnitureDustForward 4
scoreboard players set @e[tag=this_entity,limit=1] FurnitureContentForward 4
scoreboard players set @e[tag=this_entity,limit=1] FurnitureGhostUp -16
scoreboard players set @e[tag=this_entity,limit=1] FurnitureGhostForward 4
function luigis_mansion:spawn_furniture/setup/default
tag @e[tag=this_entity,limit=1] remove this_entity
data remove storage luigis_mansion:data furniture