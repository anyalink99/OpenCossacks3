# TSpeedButton Action Image

`TSpeedButton.ActionChange` and nested procedure `CopyImage` totaling 300 unique bytes are installed. Fresh Delphi MAP, full CFG, relocations, and byte-for-byte replay are verified. The nested procedure address is matched against the parent call and Delphi line table. [Proof](proof.json)

The action can assign a group and copy an image into the existing `Glyph` when it is empty. The image list stays owned by the action; `Glyph` and its canvas stay owned by the button. Proofs pin the published getter and the drawing overload with image list settings.

After editing, build the [full EXE](../../recovered/README.md). Test transitioning from an empty `Glyph` to an image from an action, preserving an assigned image, and button group behavior. These checks are pending.
