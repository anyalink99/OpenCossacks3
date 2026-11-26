# Published property records with a separate TypeInfo cell

The Pascal schema in classes.json names each declared property, type, storage/accessor role, index and default. Both the game and independently linked editor have a relocated TypeInfo self cell and a relocated class reference for each selected class. Their VMT TypeInfo slot is zero. Each class reference resolves to a VMT with a relocated self pointer and matching class name. The parent named by the property table resolves to the same parent VMT reached independently through class inheritance.

The two builds must agree on the qualified class name, immediate parent, instance size, property counts and complete order of declarations. Each credited property has the same uniquely identifiable type in both images. A native field is generated only for an independently reproduced declaration role. Classes, methods and remaining fields keep their prior owners.

Run declarations.py to freshly compile the Delphi 7 property witness and verify the editable schema against the installed editor and pinned game. Run verify.py on the immediately installed manifest to invert every credited byte, reassemble all affected chunks, and check physical ownership. The mixed build reads the generated ASM without editor access. Runtime after schema edits remains unverified.
The 54 classes contribute 6,002 fields (31,362 bytes) from 789 properties. TXResource supplies 134 properties and TXGlobalMapGenerator supplies 107.
