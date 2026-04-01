# ElvUI Stagger Tags

A lightweight ElvUI addon that adds comprehensive stagger tags for Brewmaster Monks. Display your stagger amount, percentage, and color-coded severity directly on your unit frames.

## Features

- **Multiple tag formats**: Raw values, percentages, abbreviated numbers, and combinations
- **Color-coded severity**: Automatic green/yellow/red coloring based on stagger thresholds
- **Performance optimized**: Throttled updates to minimize resource usage
- **Retail only**: Designed for World of Warcraft Retail (Stagger doesn't exist in Classic)
- **Monk only**: Automatically loads only for Monk characters

## Requirements

- **World of Warcraft**: Retail (The War Within or later)
- **ElvUI**: Latest version
- **Class**: Brewmaster Monk (addon only loads for Monks)

## Installation

### Method 1: Manual Installation

1. Download the addon files
2. Navigate to your WoW AddOns folder:
   ```
   World of Warcraft\_retail_\Interface\AddOns\
   ```
3. Create a folder named `ElvUI_StaggerTag`
4. Copy `core.lua` and `ElvUI_StaggerTag.toc` into the folder
5. Restart WoW or reload UI with `/reload`

### Method 2: Git Clone

```bash
cd "World of Warcraft\_retail_\Interface\AddOns\"
git clone https://github.com/YOUR_USERNAME/ElvUI_StaggerTag.git
```

## Available Tags

Once installed, these tags will appear in ElvUI's tag system. Access them via:
**ElvUI > UnitFrames > Player Frame > Customize Tags**

| Tag | Description | Example Output |
|-----|-------------|----------------|
| `[stagger:percent]` | Stagger as percentage of max HP | `45%` |
| `[stagger:current]` | Raw stagger value | `152487` |
| `[stagger:current:shortvalue]` | Abbreviated stagger value | `152K` |
| `[stagger:current-percent]` | Current value and percentage | `152K - 45%` |
| `[stagger:current-max]` | Stagger / Max HP format | `152K / 340K` |
| `[staggercolor]` | Color code for severity | (green/yellow/red) |
| `[stagger:deficit]` | Difference from max HP | `-188K` |

### Color Thresholds

- **Green**: < 30% of max HP (Light Stagger)
- **Yellow**: 30-60% of max HP (Moderate Stagger)
- **Red**: > 60% of max HP (Heavy Stagger)

## Usage Examples

### Basic Percentage Display
```
[stagger:percent]
```
Output: `45%`

### Colored Percentage
```
[staggercolor][stagger:percent]
```
Output: <span style="color:yellow">45%</span> (colored yellow/red/green)

### Combined Value and Percent
```
[stagger:current-percent]
```
Output: `152K - 45%`

### Custom Format with Color
```
Stagger: [staggercolor][stagger:current:shortvalue]|r ([stagger:percent])
```
Output: `Stagger: 152K (45%)` (with colored value)

### Full Custom Text
```
[staggercolor]S: [stagger:current-max]|r
```
Output: `S: 152K / 340K` (colored based on severity)

## How to Apply Tags in ElvUI

1. Open ElvUI config: `/ec`
2. Navigate to **UnitFrames** > **Player Frame**
3. Enable **Custom Texts**
4. Click **New Text** and give it a name (e.g., "Stagger")
5. In the **Text Format** field, enter your tag (e.g., `[staggercolor][stagger:percent]`)
6. Configure position, font size, and other formatting options
7. Click **Apply** or close the config to save

## Technical Details

- **Update Rate**: 0.1 seconds (throttled for performance)
- **API Used**: `UnitStagger()`, `UnitHealthMax()`
- **Stagger Spell IDs**:
  - 124275 (Light Stagger)
  - 124274 (Moderate Stagger)
  - 124273 (Heavy Stagger)

## Troubleshooting

**Tags not appearing in ElvUI?**
- Ensure you're on a Monk character
- Verify you're on Retail (not Classic)
- Type `/reload` to reload the UI
- Check that ElvUI is up to date

**Tags showing nothing?**
- Tags only display when you have active stagger
- Take damage as a Brewmaster to generate stagger
- Verify you're in Brewmaster spec (not Windwalker/Mistweaver)

**Colors not working?**
- Use `|r` to reset color after colored tags
- Example: `[staggercolor][stagger:percent]|r`

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests.

## License

This addon is free to use and modify.

## Credits

Created for the Brewmaster Monk community. Compatible with ElvUI by Tukz/Elv.

## Changelog

### Version 1.0
- Initial release
- 7 stagger tags available
- Color-coded severity system
- Optimized throttled updates
