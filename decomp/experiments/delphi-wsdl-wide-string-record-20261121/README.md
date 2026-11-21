# Delphi WSDL wide string records

This package restores six TWideStrings methods. The managed record contains a WideString at offset zero and a borrowed pointer at offset four. The exact RTTI has one managed field and an eight-byte allocation. Destruction releases the string and record. The second field passes through the collection API as an opaque pointer.

The verifier checks the constructor and destructor VMT pair, the bounded native receiver call sites, managed record RTTI, source signatures and exact relocation replay. A production install test regenerated all six poisoned slots. Source-edit and runtime verification remain pending.
