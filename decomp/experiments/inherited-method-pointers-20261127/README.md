# Inherited Delphi virtual methods

The newly installed Pascal routines provide 80 unambiguous parent method bindings for 1,130 inherited virtual slots (4,520 bytes). The editable selection records each child class and slot and the named Pascal method of its ancestor. It uses the accepted Delphi VMT layout and the published Pascal module declarations.

From the repository root, run `python decomp/experiments/inherited-method-pointers-20261127/verify.py`. The verifier checks the two class identities and their parent relation, the HIGHLOW sites, and the binding of each parent slot to an accepted compiled symbol. It inverts all selected bytes and reassembles the complete affected chunks. The mixed build retains external ownership of class allocation and the remaining VMT entries. Source-edit and runtime checks are pending.
