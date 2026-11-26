unit GB005D3018;
interface
type
TG = record Pad: array[0..$1FF] of Byte; end;
PG = ^TG;
TA = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
T30 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Boolean;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  procedure dep_004C187C(A: Integer; P: PG; C, D: Integer);
  procedure dep_004C15BC;
  procedure dep_004C17D8(A, B: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: T30;
  Pad1: array[0..$58-$34-1] of Byte;
  F58: Boolean;
  Pad2: array[0..$64-$59-1] of Byte;
  F64: PG;
  procedure sub_005D3018(A: TA);
end;
procedure dep_0088F2D0(var G: TG; O: T30);
procedure dep_0088F318(var G: TG; O: T30);
implementation
procedure T30.dep_004C187C(A: Integer; P: PG; C, D: Integer); begin end;
procedure T30.dep_004C15BC; begin end;
procedure T30.dep_004C17D8(A, B: Integer); begin end;
procedure dep_0088F2D0(var G: TG; O: T30); begin end;
procedure dep_0088F318(var G: TG; O: T30); begin end;
procedure TX.sub_005D3018(A: TA);
var B: Boolean;
begin
  if F58 and (F30.F8 <> 0) then begin
    B := F30.FC;
    if not B then
      dep_0088F2D0(A.F64^, F30);
    F30.dep_004C187C($8D00, F64, 0, 0);
    F30.dep_004C15BC;
    if F30.F10 <> 0 then
      F30.dep_004C17D8($8D00, F30.F10);
    if not B then
      dep_0088F318(A.F64^, F30);
    F58 := False;
  end;
end;
end.
