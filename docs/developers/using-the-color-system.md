# Using the Color System
!!! warning "Still in development"
    It is likely that the API for this might change, as active development of this feature is on-going.

As part of this pack's mask editing system, the Palette workstation exists to create colours.

The palette allows players to mix and match dyes to create novel colours, which can then be used with the brush,
to be painted on to masks. The colours can also be extracted in to Pigment items, which can be used on other palettes,
or as modifiers to change the colours of items in the Cosmetics Table.

## Color Provider
Certain items provide colour for the Palette. This colour information is stored in the custom data of an item.

```snbt title="minecraft:custom_data"
{
  ncrs: {
    color: {
      value: 0
    }
  }
}
```

The value is an integer that represents the colour. Use the following tool to calculate the decimal value.

<div>

<iframe src="https://tools.minecraft.wiki/static/tools/decimalColor/" style="width: 100%; height: 250px;"></iframe>
<small>(Courtesy of <a href="https://minecraft.wiki">Minecraft Wiki</a>)</small>

</div>

## Palette Integration
Items can be configured to call a callback function when used on the Palette. The callback also sets data to a special data
storage providing information about the selected colour.

### Callback Function
The following custom data must be present on an item for the callback to occur.

The field `callback` is a string to a function location.


```snbt title="minecraft:custom_data"
{
  ncrs: {
    palette: {
      callback: "example:function"
    }
  }
}
```

### Callback Data
Upon callback, the following data is written to the storage at `ncrs:api/workbench/palette`.

The callback is run as the player that used the item, but positioned at the palette.

```snbt title="ncrs:api/workbench/palette"
{
  callback: {
    pigment: {
      color: 0, # Integer representation of the selected colour
      hex: "#00000", # Hexadecimal representation of the selected colour
      enabled: true
    },
    data: { # Everything inside the `palette` data on the item
      callback: "example:function",
      ...
    },
    item: { # Full item data of the item used on the palette
      id: "minecraft:stick"
    }
  }
}
```