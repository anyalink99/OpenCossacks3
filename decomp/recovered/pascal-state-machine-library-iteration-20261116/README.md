# State machine library iteration

Four callbacks iterate the borrowed native library and dispatch compile/flush
to each machine or its noncurrent states. Load/reload also pass the global
manager value to the native root update. The code, types, and control flow are
editable Pascal; the four bodies are installed in the main mixed project.

`TScriptRootView`, `TSubManagerView`, `TLibraryView`, `TMachineView`,
`TStateView`, and `TGlobalManagerView` are borrowed views. Their objects,
collections, state VMT, and global value remain native owned. Do not allocate,
copy as owning records, or free them in source. The seven virtual slot
declarations preserve the native offsets of `Flush` and `Compile`; their
local empty probe bodies are neither installed nor source credit. Direct
library/state methods and root update have retained native declarations;
their local exception bodies are likewise never installed.

Run the experiment `verify.py` through `tools/recovery.py run` under a claim
after editing, then build the full mixed EXE according to CONTRIBUTING.md.
An edited callback needs an owned script/runtime test before claiming changed
behavior. Full image and edited behavior checks for this stage are pending.
Removing the remaining original EXE dependency requires source ownership for
the native library, machine/state VMT and collections, global manager value,
and update path.
