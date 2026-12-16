# VCL COM Automation Event Dispatch

Seven methods totaling 589 unique bytes are installed, of which 554 are outside the historical index. [Bounds](forecast.json) · [Proof](proof.json)

The batch covers IDispatch.Invoke entry, passing an OleVariant array to an event handler, returning by-reference parameters, type info methods, reference counting, and TOleServer destruction. The proof verifies RTTI layout for dynamic array TVariantArray, its OleVariant element type, sizes, references, and full CFGs.

Server activation and the COM runtime, along with remaining Delphi and Win32 methods, retain their current bindings. After editing, build the [full EXE](../../recovered/README.md) and test invoking an event with positional and named parameters, by-reference passing, and COM object release. Edit and runtime checks are pending.
