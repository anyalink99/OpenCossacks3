# Reading a streamed Delphi property value

The stock [Classes.pas](../../recovered/pascal-fast-classes-103/Classes.pas) supplies TReader.ReadPropValue at 0042A5C0. The reader borrows the TPersistent instance and its RTTI property descriptor. Its property-kind dispatch selects the appropriate reader and setter. Managed temporaries use the Delphi exception cleanup path.

The [verifier](verify.py) recompiles the Pascal unit, checks its MAP lines and closes the complete control-flow graph, including the case table and cleanup. All 94 address operands replay against the native body. Two identities need evidence beyond the routine names.

* The read-only property error uses a relocated reference cell. In each image that cell uniquely refers to the resource descriptor whose complete language map contains the string declared for SReadOnlyProperty in RTLConsts.pas.
* The method-property arm consumes vaNil via TReader.ReadValue and passes the address of an eight-byte zero TMethod record in ECX to TypInfo.SetMethodProp. The two remaining argument registers load the property descriptor and the instance. The MAP names the constant Classes.NilMethod, and each image has exactly one relocation referring to its start. On the native side it immediately follows the TPF0 signature independently located by the [accepted TWriter.WriteSignature](../delphi-stock-rtl-properties-20261120/proof.json).

Credit covers 775 unique code/table bytes, including 80 outside the historical index. The signature, error descriptor, method constant, setters and allocation of the reader or target object retain their existing owners. To exercise an edit, change the matching property-kind arm in the installed source and follow the [project build guide](../../recovered/README.md). Round-trip a component with an empty method property, then supply a named handler and a read-only property. Source-edit and in-game tests are pending.
