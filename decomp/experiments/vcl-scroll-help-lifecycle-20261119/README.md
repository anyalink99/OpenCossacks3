# VCL Scroll Position and Help File

`TControlScrollBar.Update`, `SetPosition`, and `TWinHelpViewer.HelpFile` totaling 667 unique bytes are included in the local build. The first two methods synchronize scrollbar state with Windows. `HelpFile` selects the file name and path via the existing help interface. [Inventory](forecast.json)

In both images, resolution of required `comctl32.dll` APIs, User32 fallback calls, and relocatable control cells were verified. For `WinHelpTester`, clearing of the same cell via `IntfClear` in `ShutDown` is verified. Initialization and interface ownership remain in the native library. Fresh MAP, full CFG, ABI, and replay confirmed all bodies. [Proof](proof.json)

To verify an edit, build the [full EXE](../../recovered/README.md) from the working copy. In an isolated launch, test scroll position clamping and the target path-resolution branch using your own test help file. Edit and GUI checks remain pending.
