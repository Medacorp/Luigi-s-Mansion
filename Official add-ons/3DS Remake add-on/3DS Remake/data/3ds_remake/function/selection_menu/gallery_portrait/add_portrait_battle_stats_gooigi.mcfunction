execute store result score #temp Health run data get storage luigis_mansion:data portrait_battle.gooigi_peaceful.health
execute store result score #temp2 Health run data get storage luigis_mansion:data portrait_battle.gooigi_peaceful.gooigi_health
execute store result score #temp Time run data get storage luigis_mansion:data portrait_battle.gooigi_peaceful.speed
data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.difficulty.gooigi_peaceful"}
execute unless data storage luigis_mansion:data portrait_battle.gooigi_peaceful run data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.results.speed",with:[{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"}]}
execute unless data storage luigis_mansion:data portrait_battle.gooigi_peaceful run data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.results.gooigi_health",with:[{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"}]}
execute if data storage luigis_mansion:data portrait_battle.gooigi_peaceful run function 3ds_remake:selection_menu/gallery_portrait/add_portrait_battle_stats_played_gooigi
scoreboard players reset #temp Health
scoreboard players reset #temp2 Health
scoreboard players reset #temp Time
data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {type:"text",text:""}

execute store result score #temp Health run data get storage luigis_mansion:data portrait_battle.gooigi_easy.health
execute store result score #temp2 Health run data get storage luigis_mansion:data portrait_battle.gooigi_easy.gooigi_health
execute store result score #temp Time run data get storage luigis_mansion:data portrait_battle.gooigi_easy.speed
data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.difficulty.gooigi_easy"}
execute unless data storage luigis_mansion:data portrait_battle.gooigi_easy run data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.results.speed",with:[{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"}]}
execute unless data storage luigis_mansion:data portrait_battle.gooigi_easy run data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.results.gooigi_health",with:[{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"}]}
execute if data storage luigis_mansion:data portrait_battle.gooigi_easy run function 3ds_remake:selection_menu/gallery_portrait/add_portrait_battle_stats_played_gooigi
scoreboard players reset #temp Health
scoreboard players reset #temp2 Health
scoreboard players reset #temp Time
data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {type:"text",text:""}

execute store result score #temp Health run data get storage luigis_mansion:data portrait_battle.gooigi_normal.health
execute store result score #temp2 Health run data get storage luigis_mansion:data portrait_battle.gooigi_normal.gooigi_health
execute store result score #temp Time run data get storage luigis_mansion:data portrait_battle.gooigi_normal.speed
data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.difficulty.gooigi_normal"}
execute unless data storage luigis_mansion:data portrait_battle.gooigi_normal run data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.results.speed",with:[{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"}]}
execute unless data storage luigis_mansion:data portrait_battle.gooigi_normal run data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.results.gooigi_health",with:[{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"}]}
execute if data storage luigis_mansion:data portrait_battle.gooigi_normal run function 3ds_remake:selection_menu/gallery_portrait/add_portrait_battle_stats_played_gooigi
scoreboard players reset #temp Health
scoreboard players reset #temp2 Health
scoreboard players reset #temp Time
data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {type:"text",text:""}

execute store result score #temp Health run data get storage luigis_mansion:data portrait_battle.gooigi_hard.health
execute store result score #temp2 Health run data get storage luigis_mansion:data portrait_battle.gooigi_hard.gooigi_health
execute store result score #temp Time run data get storage luigis_mansion:data portrait_battle.gooigi_hard.speed
data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.difficulty.gooigi_hard"}
execute unless data storage luigis_mansion:data portrait_battle.gooigi_hard run data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.results.speed",with:[{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"text",text:""},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"}]}
execute unless data storage luigis_mansion:data portrait_battle.gooigi_hard run data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:lore" append value {color:"white",italic:false,type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.results.gooigi_health",with:[{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"},{type:"translatable",translate:"3ds_remake:item.menu.gallery_portrait.portrait_battle.not_done"}]}
execute if data storage luigis_mansion:data portrait_battle.gooigi_hard run function 3ds_remake:selection_menu/gallery_portrait/add_portrait_battle_stats_played_gooigi
scoreboard players reset #temp Health
scoreboard players reset #temp2 Health
scoreboard players reset #temp Time