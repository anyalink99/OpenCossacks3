# Delphi resource string descriptors

Delphi's TResStringRec pairs a module variable with the identifier of a Windows string resource. This batch installs 8,358 physical bytes for resource declarations, indirect references, Pascal AnsiString array elements, and corresponding PE relocations. String text and resource IDs come from the installed JSON resource tables. The module binding is the one established by the library resource table experiment. The source placement records name one game descriptor for each unique text independently present in the game and editor. Selected import cells are unique writable references to that descriptor, read through a relocated memory operand in both programs.

For the AnsiString arrays, a proven finalizer determines the element type, size and placement. The complete ordered declaration also occurs in the separately linked editor. Each installed pointer resolves by unique literal text or a matching placement relative to two independent anchors. The verifier checks the string against the Pascal declaration.

The verifier links all selected resource texts as genuine Delphi 7 resourcestring declarations, reads their descriptors from the fresh image, and checks the two production images. It inverts every newly owned byte and uses NASM to rebuild complete affected chunks. Contiguous writable pointer cells occupy previously unused DATA manifest intervals. Existing string resources keep their original ownership.

Run `python decomp/experiments/linked-resource-descriptors-20261128/verify.py` against the materialized layer with the pinned editor available. Resource layouts and native module locations are still fixed. Changes of size or identity require relinking and runtime testing.
