# VCL Menu Window Proc, Shortcuts, and Help

Three bodies from [Menus.pas](../../recovered/pascal-fast-vcl-129/Menus.pas) and [HelpIntfs.pas](../../recovered/pascal-fast-vcl-129/HelpIntfs.pas) recover popup menu message handling, shortcut lookup, and help table-of-contents selection. Evidence pins initialized references to `Application` and `Screen`, object types, string resource, and the nested `DoClick` call.

`python decomp/experiments/delphi-popup-window-and-help-20261121/verify.py` recompiles the harness and reproduces 2,044 bytes. End-to-end edit testing via full EXE and in-game execution remain open stages.
