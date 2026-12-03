summon minecraft:item_display ~ ~ ~ {CustomName:{type:"translatable",translate:"luigis_mansion:furniture.button"},data:{entity:{namespace:"luigis_mansion",id:"furniture"},furniture_type:"button"},item_display:"head",item:{id:"minecraft:diamond_pickaxe",count:1,components:{"minecraft:item_model":"3ds_remake:furniture/button/plain","minecraft:custom_model_data":{flags:[0b]},"minecraft:custom_data":{model_data:{default:{components:{"minecraft:custom_model_data":{flags:[0b]}}},active:{components:{"minecraft:custom_model_data":{flags:[1b]}}}}}}},Tags:["furniture","immobile","this_entity"]}
execute if data storage luigis_mansion:data furniture{tags:["active"]} as @e[tag=this_entity,limit=1] run data modify entity @s item merge from entity @s item.components."minecraft:custom_data".model_data.active
execute if data storage luigis_mansion:data furniture{tags:["active"]} run tag @e[tag=this_entity,limit=1] add was_active
teleport @e[tag=this_entity,limit=1] ~ ~ ~ ~ ~
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeWidth 6
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeHeight 8
function luigis_mansion:spawn_furniture/setup/default
tag @e[tag=this_entity,limit=1] remove this_entity
data remove storage luigis_mansion:data furniture