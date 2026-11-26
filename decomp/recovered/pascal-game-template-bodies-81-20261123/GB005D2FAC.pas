unit GB005D2FAC;
//SYM TX.sub_005D2FAC
interface
type
TG = record Pad: array[0..15] of Byte; end;
PG = ^TG;
TF = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Boolean;
  procedure dep_004C187C(A: Integer; B: Integer; C: Integer; D: Integer);
end;
TH = class(TObject) Pad0: array[0..3] of Byte; F8: Integer; end;
TP = class(TObject) Pad0: array[0..$64-5] of Byte; F64: PG; end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TH;
  Pad1: array[0..$30-$18-1] of Byte;
  F30: TF;
  Pad2: array[0..$58-$34-1] of Byte;
  F58: Boolean;
  Pad3: array[0..$64-$59-1] of Byte;
  F64: Integer;
  function dep_005D316C: Boolean;
  procedure sub_005D2FAC(P: TP);
end;
procedure dep_0088F2D0(const G: TG; F: TF);
procedure dep_0088F318(const G: TG; F: TF);
implementation
procedure TF.dep_004C187C(A: Integer; B: Integer; C: Integer; D: Integer); begin end;
function TX.dep_005D316C: Boolean; begin Result := False; end;
procedure dep_0088F2D0(const G: TG; F: TF); begin end;
procedure dep_0088F318(const G: TG; F: TF); begin end;
procedure TX.sub_005D2FAC(P: TP);
var B: Boolean;
begin
  if dep_005D316C and (F30.F8 <> 0) and not F58 then begin
    B := F30.FC;
    if not B then
      dep_0088F2D0(P.F64^, F30);
    F30.dep_004C187C($8D00, F64, F14.F8, 0);
    if not B then
      dep_0088F318(P.F64^, F30);
    F58 := True;
  end;
end;
end.
