function 3ds_remake:room/portrait_battle/convert_time
execute in minecraft:overworld run setblock 27 0 0 minecraft:oak_sign{allow_op_features:1b,front_text:{messages:[{color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.results.speed",with:[{type:"score",score:{name:"#temp6",objective:"Time"}},{type:"score",score:{name:"#temp5",objective:"Time"}},{type:"score",score:{name:"#temp4",objective:"Time"}},{type:"score",score:{name:"#temp3",objective:"Time"}},{type:"score",score:{name:"#temp2",objective:"Time"}},{type:"score",score:{name:"#temp",objective:"Time"}}]},{color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.results.gooigi_health",with:[{type:"score",score:{name:"#temp",objective:"Health"}},{type:"score",score:{name:"#temp2",objective:"Health"}}]},{type:"text",text:""},{type:"text",text:""}]}}
execute in minecraft:overworld run data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append from block 27 0 0 front_text.messages[0]
execute in minecraft:overworld run data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append from block 27 0 0 front_text.messages[1]
execute in minecraft:overworld run setblock 27 0 0 minecraft:bedrock
scoreboard players reset #temp2 Time
scoreboard players reset #temp3 Time
scoreboard players reset #temp4 Time
scoreboard players reset #temp5 Time
scoreboard players reset #temp6 Time