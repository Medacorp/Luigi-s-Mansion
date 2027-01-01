$function $(mansion_namespace):room/portrait_battle/prepare_mansion/$(mansion_id)
data modify storage luigis_mansion:data current_state.luigis_mansion.current_data.lowest_health_gooigi set value 50
data modify storage luigis_mansion:data current_state.luigis_mansion.current_data.portrait_battle set from storage luigis_mansion:data selected_option.portrait_ghost
data modify storage luigis_mansion:data current_state.luigis_mansion.current_data.portrait_battle.mode set from storage luigis_mansion:data selected_option.mode
data modify storage luigis_mansion:data current_state.luigis_mansion.current_data.portrait_battle.position set from storage luigis_mansion:data selected_option.portrait_battle_position
data modify storage luigis_mansion:data current_state.luigis_mansion.current_data.portrait_battle.portraits set from storage luigis_mansion:data selected_option.portraits
$data modify storage luigis_mansion:data current_state.3ds_remake.loaded_mansion.high_scores set from storage luigis_mansion:data current_state.luigis_mansion.portrait_ghosts_defeated_in.$(portrait_ghost_namespace).$(portrait_ghost_id)[{mansion:{namespace:"$(mansion_namespace)",id:"$(mansion_id)"}}]
execute if entity @a[tag=gooigi,limit=1] run data modify storage luigis_mansion:data current_state.luigis_mansion.current_data.portrait_battle.gooigi set value 1b

gamemode spectator @a
gamemode adventure @s
gamemode adventure @a[tag=gooigi,limit=1]
scoreboard players set @a Health 0
scoreboard players set @s Health 100
scoreboard players set @a[tag=gooigi,limit=1] Health 50
scoreboard players set @a LoadedChunks 0
tag @e[tag=luigi] remove cannot_be_removed
tag @e[tag=luigi] add remove_from_existence
tag @s add portrait_battle
tag @a remove loaded_chunks
data modify storage luigis_mansion:data dialogs set value [{name:{namespace:"3ds_remake",id:"portrait_battle/start"},progress:0}]
function 3ds_remake:selection_menu/gallery_portrait/exit
execute as @a[tag=using_selection_menu] run function luigis_mansion:selection_menu/close

$function $(mansion_namespace):room/portrait_battle/battle/$(portrait_ghost_namespace)/$(portrait_ghost_id)/$(mansion_id)