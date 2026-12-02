data modify storage ncrs:modifiers/id_card lore set value {translate: "ncrs.empty", font: "minecraft:default", fallback: "", with: []}

data modify storage ncrs:modifiers/id_card lore.fallback set from storage ncrs:api/modifier callback.input.cosmetic.components."minecraft:writable_book_content".pages[0].raw
data modify storage ncrs:modifiers/id_card lore.with append value {player:{id:[0,0,0,0]}, color: "white"}
data modify storage ncrs:modifiers/id_card lore.with[0].player set from storage ncrs:api/modifier callback.input.cosmetic.components."minecraft:profile"

data modify storage ncrs:modifiers/id_card lore.with append value {text: "", color: "white"}
data modify storage ncrs:modifiers/id_card lore.with[-1].text set from storage ncrs:api/modifier callback.input.cosmetic.components."minecraft:profile".name

item modify entity @s container.0 ncrs:workbench/cosmetics_bench/modifiers/id_card