# Window Focus, Shortcuts, and VCL Mask Position

Three bodies from [Forms.pas](../../recovered/pascal-vcl-142/Forms.pas), [Mask.pas](../../recovered/pascal-vcl-142/Mask.pas), and [Menus.pas](../../recovered/pascal-fast-vcl-129/Menus.pas) recover form window handling, cursor positioning in masks, and menu accelerator recalculation. For both `LeadBytes` checks, the full 256-bit set, byte-bounded indexing, and absence of incoming branches bypassing the mask are proven. Ownership of focus variables, taskbar message registration, and bindings to original VCL objects are preserved.

`python decomp/experiments/delphi-vcl-form-and-lead-byte-20261121/verify.py` builds two Delphi harnesses and verifies 2,890 bytes. End-to-end edit verification and in-game execution remain open stages.
