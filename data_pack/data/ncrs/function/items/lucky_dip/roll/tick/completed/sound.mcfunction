data modify storage ncrs:items/lucky_dip/roll temp.initial_rarity set from storage ncrs:items/lucky_dip/roll data.base_rarity
data modify storage ncrs:items/lucky_dip/roll temp.rolled_rarity set from storage ncrs:items/lucky_dip/roll data.roll.cosmetic.rarity

function ncrs:items/lucky_dip/roll/tick/completed/compare_rarities.macro with storage ncrs:items/lucky_dip/roll temp

scoreboard players operation #big_rarity ncrs.items.lucky_dip.roll = #initial_rarity ncrs.items.lucky_dip.roll
scoreboard players add #big_rarity ncrs.items.lucky_dip.roll 1

execute if score #rolled_rarity ncrs.items.lucky_dip.roll > #big_rarity ncrs.items.lucky_dip.roll run return run playsound ncrs:item.lucky_dip.complete_big_upgrade player @s ~ ~ ~
execute if score #rolled_rarity ncrs.items.lucky_dip.roll > #initial_rarity ncrs.items.lucky_dip.roll run return run playsound ncrs:item.lucky_dip.complete_upgrade player @s ~ ~ ~
playsound ncrs:item.lucky_dip.complete player @s ~ ~ ~