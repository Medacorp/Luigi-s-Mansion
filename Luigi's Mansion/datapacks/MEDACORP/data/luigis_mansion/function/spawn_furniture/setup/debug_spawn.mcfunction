data modify storage luigis_mansion:data furniture merge value {}
summon minecraft:marker ~ ~ ~ {Tags:["debug_spawn","remove_from_existence"]}
teleport @e[tag=debug_spawn,limit=1] ~ ~ ~ ~ ~
execute in minecraft:overworld run setblock 27 0 0 minecraft:oak_sign{allow_op_features:1b,front_text:{messages:[{type:"translatable",translate:"luigis_mansion:message.hover_event",with:[{type:"selector",selector:"@e[tag=this_entity,limit=1]",hover_event:{action:"show_text",value:[{source:"entity",entity:"@e[tag=debug_spawn,limit=1]",type:"nbt",nbt:"Pos"},{type:"text","text":"\n"},{source:"entity",entity:"@e[tag=debug_spawn,limit=1]",type:"nbt",nbt:"Rotation"},{type:"text","text":"\n"},{source:"storage",storage:"luigis_mansion:data",type:"nbt",nbt:"furniture"}]}}]},{type:"text",text:""},{type:"text",text:""},{type:"text",text:""}]}}
execute in minecraft:overworld if entity @e[tag=this_entity,tag=!remove_from_existence,tag=!dead,limit=1] run data modify storage luigis_mansion:data debug_message.spawned_furniture append from block 27 0 0 front_text.messages[0]
execute in minecraft:overworld run setblock 27 0 0 minecraft:bedrock
kill @e[tag=debug_spawn,limit=1]