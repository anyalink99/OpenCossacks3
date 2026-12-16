# VCL Docking Window Messages and Splitter Rendering

13 TDockTree and TSplitter methods totaling 1,764 unique bytes are installed, of which 1,423 are outside the historical index. [Bounds](forecast.json) · [Proof](proof.json)

TDockTree.WindowProc routes mouse, cursor change, hint, and docking notifications. Related methods scale, shift, and remove zones, perform mouse hit-testing, and draw the splitter. TSplitter methods update the line, handle keys, and free allocated resources. The proof verifies child control types, the cursor table, and the position of PATINVERT in Win32 PatBlt arguments. References to global Screen and other VCL methods keep their bindings to the base image.

After editing, build the [full EXE](../../recovered/README.md) and verify mouse dragging of the splitter, cursor changes, hints, and closing a docked window. Edit and runtime checks are pending.
