execute store result score $world_time ncrs.global run time query gametime

function ncrs:workbench/cosmetics_bench/_tick

execute as @a at @s run function ncrs:player
execute as @e[type=item,tag=!ncrs.item.ignore] at @s run function ncrs:item