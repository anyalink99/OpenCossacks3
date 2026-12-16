# TNT Unicode Message Queue and Idle Handler

Four bodies totaling 200 unique bytes are installed from Pascal, including 67 outside the historical index. Fresh Delphi MAP, VMT, stdcall ABI, full CFGs, and relocation replay confirm the intervals. [Bounds](forecast.json) · [Proofs](proof.json)

Matched creation and removal of the current thread's window hook, SetWindowsHookExW result checking, forwarding to the next hook, and the idle handler. Pointers to the application object and HHOOK are bound to TntForms initialization and finalization, and OnIdle to Execute and Update events.

ProcessMessage remains in the base image. Its class check reads cell 0x8F20B8 instead of the TTntForm VMT read by the Delphi carrier. The proof binds the call to original WM_CHAR handling, Unicode dispatch, and the accepted IsDlgMsg. Recovering the class check and installing ProcessMessage are deferred.

After editing, build the [full EXE](../../recovered/README.md). Test idle detection, Unicode WM_CHAR delivery on the window thread, and hook cleanup on exit. Source-edit and execution verification remain pending.
