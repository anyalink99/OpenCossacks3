# Component and property streaming in Classes

The installed [Classes.pas](../../recovered/pascal-fast-classes-103/Classes.pas) matches the Delphi 7 reference. The [verifier](verify.py) builds the detailed MAP anew and checks the complete control-flow graph, operands and native replay for each routine.

| Method | Native VA | Bytes | Responsibility |
| --- | --- | ---: | --- |
| TReader.ReadComponent | 00429A88 | 562 | Reads a component and handles cleanup on failure |
| TReader.ReadProperty | 0042A23C | 478 | Resolves a streamed property name through RTTI |
| IsDefaultPropertyValue | 0042C9BC | 357 | Dispatches comparisons by property kind |
| TWriter.WriteProperty | 0042D3EC | 332 | Dispatches property serialization by kind |

The methods keep the Delphi register calling convention, instance and property pointer types, and original cleanup paths. RTTI descriptors and component state retain their existing owners. The shared reference in ReadComponent is corroborated at the same operand in the accepted CheckSubComponents body. The accepted GetPropInfo overload supplies an independent call edge to the lookup helper used by ReadProperty. Its ten internal operands reproduce the complete 112-byte helper. Only the four Pascal bodies listed above receive credit.

The four half-open intervals cover 1,729 unique bytes, including 290 outside the historical code index. Their three linker profiles are recorded in separate manifest layers. To reproduce the proof, run verify.py under the shared interval claim with the repository compiler path wrapper. To exercise an edit, change the installed Pascal property handling, preserve the method ABI, rebuild using the [project guide](../../recovered/README.md) and round-trip components with default, inherited and explicitly stored properties. Source-edit and runtime validation remain pending.
