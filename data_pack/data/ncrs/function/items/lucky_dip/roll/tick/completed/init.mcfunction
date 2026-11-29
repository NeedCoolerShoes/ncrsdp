function ncrs:items/lucky_dip/roll/tick/completed/sound

loot replace entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b container.0 loot ncrs:cosmetics/blank

execute unless data storage ncrs:items/lucky_dip/roll data.roll.cosmetic.rarity run data modify storage ncrs:items/lucky_dip/roll data.roll.cosmetic.rarity set value "common"

data modify entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b item.components."minecraft:custom_data".ncrs.cosmetic set from storage ncrs:items/lucky_dip/roll data.roll.cosmetic
data modify entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b item.components."minecraft:item_name".extra append from storage ncrs:items/lucky_dip/roll data.roll.cosmetic.item.name
data modify entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b item.components."minecraft:item_model" set from storage ncrs:items/lucky_dip/roll data.roll.cosmetic.item.model
data modify entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b item.components."minecraft:lore" set from storage ncrs:items/lucky_dip/roll data.roll.cosmetic.item.description

function ncrs:items/lucky_dip/roll/tick/completed/set_rarity.macro with storage ncrs:items/lucky_dip/roll data.roll.cosmetic