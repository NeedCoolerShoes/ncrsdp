$data modify entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b item.components."minecraft:tooltip_style" set value "ncrs:cosmetics/$(rarity)"
$data modify entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b item.components."minecraft:item_name".color set from storage ncrs:utils/registries rarities[{id: "$(rarity)"}].hex
