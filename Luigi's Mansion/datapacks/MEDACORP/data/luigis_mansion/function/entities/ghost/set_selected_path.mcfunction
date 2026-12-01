$data modify entity @s data.path set from storage luigis_mansion:data paths[$(index)]
scoreboard players set @s TargetTask 5
data modify entity @s data.previous_path set from entity @s data.path
function luigis_mansion:entities/ghost/target_task/go_to_next_path_step