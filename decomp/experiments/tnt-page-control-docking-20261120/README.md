# TNT PageControl Unicode Messages and Docking

Two TTntPageControl methods totaling 602 unique bytes are installed, all 602 outside the historical index. [Bounds](forecast.json) · [Proofs](proof.json)

WndProc translates tab-text change messages to Unicode where supported by the platform. CMDockNotification reads the window caption and truncates it at the first newline. The proof links the Unicode flag to the accepted initialization and verifies the tab/window classes and the TCIF_RTLREADING table.

Dispatch to base VCL, text storage, and Win32 APIs retain their existing bindings. After editing, build the [full EXE](../../recovered/README.md) and test Unicode captions, reading direction, and dock notifications. Source-edit and runtime verification remain pending.
