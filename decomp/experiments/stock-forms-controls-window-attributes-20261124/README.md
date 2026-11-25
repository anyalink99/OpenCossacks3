# Layered form attributes and input method mode

[TCustomForm.SetLayeredAttribs](../../recovered/pascal-vcl-130/Forms.pas) updates the extended window style and applies the form's alpha and transparent-color settings. [SetImeMode](../../recovered/pascal-vcl-130/Controls.pas) obtains the input context, changes the conversion or open mode, and releases the context. Both installed units match the Delphi 7 reference sources.

The [verifier](verify.py) compiles the official-vcl-130 carrier with a detailed MAP, checks source ownership, complete control flow and instruction sizes, and reproduces each native body through relocation replay. Previously accepted callers identify the window APIs and the loaded IMM32 function pointers. The two consecutive Boolean-indexed Integer arrays in Forms have the values (0, 2) and (0, 1). Their aligned 16-byte representation occurs once in writable non-executable native sections after excluding storage containing relocation fields. Their compiled MAP names establish the order and spacing.

| Procedure | Native VA | Unique bytes |
|---|---|---:|
| Forms.TCustomForm.SetLayeredAttribs | 00479968 | 215 |
| Controls.SetImeMode | 00496FC8 | 217 |

The accepted code occupies 432 bytes in the historical index. The Windows APIs, callback cells and flag tables are dependencies. They receive no additional credit. The [frozen proof](proof.json) records the static checks. Source-edit and runtime checks are pending.
