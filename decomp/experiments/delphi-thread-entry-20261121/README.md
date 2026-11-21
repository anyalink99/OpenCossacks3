# Delphi thread entry and cleanup

Classes.ThreadProc installs 165 bytes from the existing Delphi Classes.pas.
A compiler-only export keeps the real TThread constructor and its registered
callback in the detailed MAP. The constructor's relocated ECX callback
operand independently identifies ThreadProc in each image.

The proof covers TThread instance layout, the complete catch/finally frame
stack, acquired exception storage, the return value, termination callback
and final thread cleanup. The native thread and synchronization services retain
their known entry points. The scoped production replay restores the slot.

Use the mixed project build entry to verify edits. A runtime test should use
owned threads for normal return, a raised exception and FreeOnTerminate.
Source-edit and in-game testing are pending.
