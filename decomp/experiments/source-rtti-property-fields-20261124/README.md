# Published Property Fields of Delphi Classes

RTL, VCL, and compatible library source sets are compiled with the pinned Delphi compiler. Across 1,725 properties in 91 classes, 9,051 fields totaling 32,754 bytes in the `CODE` section are verified. The model is based on `TPropInfo` from `TypInfo`. Each field pins unit, class, property name, role, parameter, and source set.

For each property, the checker locates the Pascal declaration in the same class, finds the compiled VMT via its self-reference, and checks instance size. From that class's RTTI it computes the start of the property list. Owner, unit, property, and property-type names are verified in both images. Offsets inside `TPropInfo` follow the fixed Delphi 7 layout. `field`/`virtual` modes for getter, setter, and `stored` carry an instance-field offset or virtual-method offset; remaining values represent missing accessor, constant `stored`, index, default value, or name ordinal.

`selection.json` holds the model parameters. Pure generator `typed_entries(root)` emits NASM expressions and two- or four-byte integers. The original EXE is needed only for record placement and equality checks. Type fields, static method addresses, name strings, and data already owned by other sources lie outside this batch.

From the root of a prepared clone:

    python tools/recovery.py run --claim CLAIM --batch decomp/experiments/source-rtti-property-fields-20261124/recovery-targets.json -- python decomp/experiments/source-rtti-property-fields-20261124/verify.py

The verifier recompiles the sources, compares typed fields and placement, then overwrites all owned bytes in a copy of the EXE and restores every field from the format. Editing a property declaration requires updating the RTTI model and re-verifying. The full mixed build installs the model at the shared checkpoint. Behavioral execution after edits was not tested separately.
