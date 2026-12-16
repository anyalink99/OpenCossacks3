# Refresh Rate / Display Mode Fix

## Purpose

Cossacks 3 does not correctly handle refresh-rate changes when the screen resolution stays the same.

Example:

```text
2560x1440 @ 60 Hz
    ->
2560x1440 @ 75 Hz
```

The original game may decide that the display mode is already correct because width, height, and color depth match.

There is also a second problem in the video settings UI: the selected refresh rate may not be marked as the default mode, especially on the first opening of the settings screen.

The fix corrects both parts:

1. apply the requested refresh rate even when resolution and BPP are unchanged;
2. mark the exact resolution + refresh-rate entry as `Default=True` in the settings parser.

---

## Main Objects

The refresh rate is stored in:

```text
TMainForm
    +0x2FC -> TXProject

TXProject
    +0x54  -> TXViewer

TXViewer
    +0x30  -> TOSWFullScreenViewer

TOSWFullScreenViewer
    +0x34  Width
    +0x38  Height
    +0x64  ScreenDepth
    +0x66  SwitchedResolution
    +0xE1  VSync
    +0xE4  RefreshRate
    +0xF8  ScreenMode
```

Known Delphi class pointers:

```text
TMainForm             0x008EE0E0
TXProject             0x0070EFC4
TXViewer              0x0057BCDC
TOSWFullScreenViewer  0x0057AAD0
```

Important note:

```text
The first DWORD in the Delphi object is the class pointer
(VMT block base + 0x4C), not the beginning of the VMT block.
```

---

## Display Mode Table

The game keeps available display modes in:

```text
Display_ModeTable_00903874
Display_ModeCount_008F701C
```

Each entry is 10 bytes:

```cpp
struct DisplayMode
{
    uint16_t width;        // +0
    uint16_t height;       // +2
    uint8_t  bpp;          // +4
    uint8_t  refreshRate;  // +5
    uint32_t namePtr;      // +6
};
```

---

## Main Runtime Flow

The important display flow is:

```text
TOSWFullScreenViewer settings
    |
    |-- Display_ApplyFullScreenSettings_0057B014
    |      |
    |      |-- compare current width
    |      |-- compare current height
    |      |-- compare current BPP
    |      |
    |      |-- original game can stop here
    |      |   even when refresh rate is different
    |      |
    |      `-- Display_FindBestMode_0057A4BC
    |              |
    |              `-- find mode in Display_ModeTable_00903874
    |
    `-- Display_ApplyDisplayMode_0057A890
```

The original code called `Display_FindBestMode_0057A4BC` with refresh rate `0`.

That means refresh rate was not used when selecting the requested display mode.

---

## Part 1: Pass the Requested Refresh Rate

Function:

```text
Display_ApplyFullScreenSettings_0057B014
```

Call site:

```text
VA  0x0057B040
RVA 0x0017B040
```

Original behavior:

```text
Display_FindBestMode(width, height, bpp, 0)
```

The fix replaces the zero refresh argument with:

```text
TOSWFullScreenViewer.RefreshRate
```

from:

```text
viewer + 0xE4
```

New behavior:

```text
Display_FindBestMode(width, height, bpp, requestedRefreshRate)
```

Important function:

```text
Display_FindBestMode_0057A4BC
```

---

## Part 2: Do Not Skip a Refresh-Only Change

The original `Display_ApplyFullScreenSettings_0057B014` has an early-exit check.

If width, height, and BPP already match, the game can decide that nothing needs to be changed.

This is wrong for:

```text
2560x1440 @ 60
    ->
2560x1440 @ 75
```

because width, height, and BPP are identical.

Hook site:

```text
VA  0x0057B08E
RVA 0x0017B08E
```

The fix keeps the original BPP comparison, then also compares:

```text
actual Windows refresh rate
vs
requested TOSWFullScreenViewer.RefreshRate
```

The actual Windows refresh rate is read with:

```text
EnumDisplaySettingsA(..., ENUM_CURRENT_SETTINGS, ...)
```

If the refresh rate is different, the fix forces the original function to continue and apply the display mode.

Important:

```text
This Windows refresh-rate query is used only for deciding
whether a mode change is required.
```

It is not used to decide which UI entry should be `Default=True`.

---

## Video Settings UI Flow

The resolution/refresh-rate list is created by:

```text
DMScript_GetAvailableResolutionsToActiveParser_006AEAC0
```

The script later reads entries such as:

```text
MaxFrequency
Default
```

and uses `Default=True` to select the current mode in the UI.

Relevant high-level flow:

```text
Video settings screen
    |
    |-- load saved Frequency
    |
    |-- initialize TXViewer refresh rate
    |
    `-- DMScript_GetAvailableResolutionsToActiveParser_006AEAC0
            |
            |-- iterate Display_ModeTable_00903874
            |
            |-- Width
            |-- Height
            |-- MaxFrequency
            |
            `-- Default=True for the selected mode
```

---

## Original UI Bug

The original parser checks only width and height when setting `Default=True`.

Conceptually:

```cpp
if (mode.width == currentWidth &&
    mode.height == currentHeight)
{
    Default = true;
}
```

This is not enough because the table may contain:

```text
2560x1440 @ 59
2560x1440 @ 60
2560x1440 @ 75
```

The fix requires the refresh rate to match too:

```cpp
if (mode.width == currentWidth &&
    mode.height == currentHeight &&
    mode.refreshRate == gameSelectedRefreshRate)
{
    Default = true;
}
```

Only the first exact duplicate entry is allowed to receive `Default=True`.

---

## Parser Hook

Function:

```text
DMScript_GetAvailableResolutionsToActiveParser_006AEAC0
```

Default block:

```text
VA  0x006AECEE
RVA 0x002AECEE
```

Continue when default:

```text
VA  0x006AECF5
RVA 0x002AECF5
```

Skip default:

```text
VA  0x006AECFC
RVA 0x002AECFC
```

`"Default"` key:

```text
VA  0x006AEDBC
RVA 0x002AEDBC
```

Original displaced bytes:

```text
B1 01 BA BC ED 6A 00
```

The hook checks the current mode entry and sets `Default=True` only when its refresh rate matches:

```text
TOSWFullScreenViewer + 0xE4
```

---

## Important 59 Hz / 60 Hz Detail

Do not use the current Windows refresh rate to decide the parser `Default` entry.

Windows may report:

```text
59 Hz
```

for a display mode that the game stores and shows as:

```text
60 Hz
```

The video settings script hides modes below 60 Hz.

So this would be wrong:

```text
Windows current mode = 59
-> mark 2560x1440@59 as Default
-> UI hides it
-> no visible selected item
```

For the parser, always compare against the refresh rate selected by the game:

```text
TOSWFullScreenViewer.RefreshRate (+0xE4)
```

Do not normalize `59 -> 60`.

---

## First Opening of Video Settings

Another bug was found during testing.

At startup, the original game explicitly clears the viewer refresh rate:

```asm
008EEAEA  MOV EAX,[ESI+0x2FC]
008EEAF0  MOV EAX,[EAX+0x54]
008EEAF3  XOR EDX,EDX
008EEAF5  CALL TXViewer_SetRefreshRate_0057C600
```

So:

```text
TOSWFullScreenViewer.RefreshRate = 0
```

before the video settings parser runs.

Result:

```text
first opening:
    viewer +0xE4 = 0
    no mode gets Default=True

second opening:
    viewer +0xE4 contains saved Frequency
    correct mode gets Default=True
```

The fix initializes the viewer refresh rate from the saved video profile before the first parser call.

---

## Startup Refresh Functions

### GameStartup_InitializeViewer_008EE5B8

Original startup code calls:

```text
TXViewer_SetRefreshRate_0057C600
```

with:

```text
EDX = 0
```

The fix intercepts this path and preserves a configured or already known refresh rate when possible.

Relevant startup site:

```text
VA  0x008EEAF3
RVA 0x004EEAF3
```

### TXViewer_SetRefreshRate_0057C600

Stores the refresh rate in:

```text
TXViewer
    +0x30 -> TOSWFullScreenViewer
                 +0xE4 = refresh rate
```

The fix also traces calls to this setter for diagnostics.

---

## First Parser Initialization

Before the first call to:

```text
DMScript_GetAvailableResolutionsToActiveParser_006AEAC0
```

the fix reads the saved:

```text
Frequency
```

from the same video-settings profile used by the game.

First parser call:

```text
VA  0x008EB7B2
RVA 0x004EB7B2
```

Configured `Frequency` getter call:

```text
VA  0x008EB85F
RVA 0x004EB85F
```

Important:

```text
0x008EB85F is the CALL instruction.

0x008EB85D is two bytes too early and belongs to the previous instruction.
```

The saved value is written into the viewer before the parser builds the list.

This makes the first opening of the video settings screen work correctly.

---

## Important Functions

```text
0x0057A4BC  Display_FindBestMode_0057A4BC
0x0057A700  Display_InitDefaultMode_0057A700
0x0057A890  Display_ApplyDisplayMode_0057A890

0x0057B014  Display_ApplyFullScreenSettings_0057B014
0x0057B1C4  Display_FullScreenViewerSetMode_0057B1C4

0x0057C5F4  TXViewer_GetRefreshRate_0057C5F4
0x0057C600  TXViewer_SetRefreshRate_0057C600

0x006AEAC0  DMScript_GetAvailableResolutionsToActiveParser_006AEAC0

0x008EE5B8  GameStartup_InitializeViewer_008EE5B8
```

Useful globals:

```text
0x00903874  Display_ModeTable_00903874
0x008F701C  Display_ModeCount_008F701C
0x00906068  TMainForm global
```

---

## Fix Summary

The fix changes several related behaviors.

### Display mode selection

Original:

```text
FindBestMode(width, height, bpp, 0)
```

Fixed:

```text
FindBestMode(width, height, bpp, viewer.RefreshRate)
```

### Early exit

Original:

```text
width == current
height == current
bpp == current
-> do nothing
```

Fixed:

```text
width == current
height == current
bpp == current
refresh == current
-> do nothing

otherwise
-> apply display mode
```

### UI Default mode

Original:

```text
Default = width/height match
```

Fixed:

```text
Default = width/height/refresh match
```

### First settings opening

Original:

```text
startup sets RefreshRate = 0
parser runs
no exact Default mode
```

Fixed:

```text
read saved Frequency
initialize viewer RefreshRate
parser runs
correct mode receives Default=True
```

---

## Config

Production config:

```ini
[Fixes]
RefreshRate=1
```

When disabled, the game should keep its original behavior.

---

## Implementation Safety

Every hook site must verify the expected original bytes before patching.

If any signature does not match:

```text
do not install the RefreshRateFix
log the exact site and byte mismatch
```

The installation should be all-or-nothing. If one hook fails after another hook was installed, restore the original bytes.

---

## Where to Look Later

Start here when investigating this fix:

```text
Display mode application:
    0x0057B014  Display_ApplyFullScreenSettings_0057B014
    0x0057B040  call to Display_FindBestMode
    0x0057B08E  early-exit/BPP comparison
    0x0057A4BC  Display_FindBestMode_0057A4BC

Refresh storage:
    0x0057C600  TXViewer_SetRefreshRate_0057C600
    TXViewer +0x30
    TOSWFullScreenViewer +0xE4

Video settings parser:
    0x006AEAC0  DMScript_GetAvailableResolutionsToActiveParser_006AEAC0
    0x006AECEE  Default hook
    0x006AECF5  Default continuation
    0x006AECFC  not-default continuation

Startup / first settings opening:
    0x008EE5B8  GameStartup_InitializeViewer_008EE5B8
    0x008EEAF3  startup refresh setter setup
    0x008EB7B2  first resolution parser call
    0x008EB85F  saved Frequency getter call

Display modes:
    0x00903874  Display_ModeTable_00903874
    0x008F701C  Display_ModeCount_008F701C
```

The shortest mental model is:

```text
saved Frequency
    ->
TOSWFullScreenViewer.RefreshRate (+0xE4)
    ->
Display_FindBestMode(..., refresh)
    ->
apply mode even if only refresh changed

and

TOSWFullScreenViewer.RefreshRate (+0xE4)
    ->
DMScript_GetAvailableResolutionsToActiveParser
    ->
exact mode gets Default=True
```
