# Stock unit WinHelpViewer for two accepted template bodies (source revision, no byte credit)

`WinHelpViewer.pas` is a byte copy of the Delphi 7 VCL unit (reference/delphi7/Source/Vcl/WinHelpViewer.pas,
SHA-256 ee38ba07..., the same file as pascal-vcl-142/WinHelpViewer.pas; `.gitattributes` keeps its CRLF bytes). The
layer installs only TWinHelpViewer.CanShowTableOfContents (0x46E75C) and TWinHelpViewer.NotifyID (0x46E930), which
game-template-bodies-37 had installed as template stubs. Unit evidence: IDR names both routines in the WinHelpViewer
segment; they are the targets of TWinHelpViewer's ICustomHelpViewer/IExtendedHelpViewer thunks.

Eliminated dependency: the stub classes TV0046E75C/TV0046E930 of game-template-bodies-37. Remaining: the
TInterfacedObject template stubs that the same thunk block calls (System revision pending). Behavior and source-edit
tests: pending.
