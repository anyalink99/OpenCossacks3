# WinHelp Viewer Window Enumeration and Destruction

Three bodies totaling 202 bytes from `WinHelpViewer.pas`. [Bounds](forecast.json) · [Proof](proof.json)

Two window callbacks write their result into the passed `TWinHelpFinder`
record. They use `GetClassNameA` and the full ANSI names `MS_WINHELP` and
`#32770`. The destructor clears the viewer reference and calls the base
destructor. Its owner is confirmed by the `TWinHelpViewer` VMT destructor
slot, and the viewer reference is established by the producer that allocates
an instance of that exact class.

Calling procedures and the Win32 WinHelp implementation retain their bindings.
After editing, build the [full EXE](../../recovered/README.md) and test in an
isolated launch detecting the main window and dialog, as well as freeing the
viewer on close. Edit and runtime checks are pending.
