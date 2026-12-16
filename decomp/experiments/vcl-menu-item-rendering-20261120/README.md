# VCL Menu Item Measurement and Rendering

Nine TMenuItem methods totaling 2,008 unique bytes are installed, of which 439 are outside the historical index. [Bounds](forecast.json) · [Proof](proof.json)

The batch covers item measurement, caption and separator drawing, insertion into a Win32 menu, positioning, attachment to a parent, and destruction. The proof verifies Win32 flag tables, the fsBold mask, string constants, and use of shared CommandPool and ShortCutItems references in the destructor.

Global objects, Win32 drawing calls, and some sibling item methods retain existing bindings. After editing, build the [full EXE](../../recovered/README.md) and test separator sizing and drawing, disabled items, keyboard shortcuts, reparenting, and text direction. Edit and runtime checks are pending.
