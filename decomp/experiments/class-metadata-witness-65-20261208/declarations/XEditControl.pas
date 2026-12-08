unit XEditControl;

{ Sixty-fifth route (class-metadata-witness-65, ANON17): the edit control of the native unit XEditControl (RTTI unit
  name). Field names after the XML attributes of its load routine 0x5A7624 (NormalMat, HoverMat, SelStart, EditChar,
  MaxLength, EditFilter); FDrawOffset and FWantReturns are descriptive; never-accessed spans are FUnknown<OFFSET>
  (owner decision 2026-12-07). The own field block starts at $268 (parent InstanceSize $264 rounded up to the 8-byte
  alignment of the ancestors' method pointer fields). declarations.json cites the native accesses. Methods are outside this description. }

interface

uses OSWGui;

type
  TXEditControl = class(TOSWImageGuiControl)
  private
    FNormalMat: String;                          { 268 }
    FHoverMat: String;                           { 26C }
    FUnknown270: Integer;                        { 270 no access in any build; type not evidenced; owner decision 2026-12-07 }
    FUnknown274: Integer;                        { 274 no access in any build; type not evidenced; owner decision 2026-12-07 }
    FSelStart: Integer;                          { 278 }
    FEditChar: Char;                             { 27C }
    FMaxLength: Integer;                         { 280 }
    FEditFilter: String;                         { 284 }
    FDrawOffset: Integer;                        { 288 identifier not evidenced; role from code }
    FWantReturns: Boolean;                       { 28C identifier not evidenced; role from code }
  end;

implementation

end.
