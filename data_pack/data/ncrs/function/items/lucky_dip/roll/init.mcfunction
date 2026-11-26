advancement revoke @s only ncrs:items/lucky_dip

execute unless score @s ncrs.items.lucky_dip.cooldown matches 1.. run function ncrs:items/lucky_dip/roll/assign

scoreboard players set @s ncrs.items.lucky_dip.cooldown 2