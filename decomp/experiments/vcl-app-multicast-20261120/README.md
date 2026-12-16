# VCL Application Event Multicasting

Nine TMultiCaster methods totaling 1,378 unique bytes are installed, including 1,203 outside the historical index. [Bounds](forecast.json) · [Proofs](proof.json)

The TMultiCaster constructor hooks application events to its multicast dispatchers. The batch covers action execution, activation, minimization, messages, help, hints, and exceptions. The destructor clears the MultiCaster pointer and unhooks handlers. Delphi MAP and the corresponding constructor fields and VMT establish owners. Forms.Application and AppEvnts.MultiCaster pointers are verified by initialization code. The exception filter uses the EAbort class.

Remaining multicast methods, object creation, and global variables remain bound to the base image. After editing, build the [full EXE](../../recovered/README.md) and test call ordering with multiple subscribers, handled flags, and handler removal. Source-edit and runtime verification remain pending.
