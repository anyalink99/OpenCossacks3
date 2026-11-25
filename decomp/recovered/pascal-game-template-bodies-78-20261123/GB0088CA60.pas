unit GB0088CA60;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TK = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TVec4;
end;
TItem = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TK;
  F14: Single;
  F18: Single;
  F1C: Single;
end;
PItemArr = ^TItemArr;
TItemArr = array[0..0] of TItem;
TL88 = class(TObject)
  function dep_00425DDC: Integer;
end;
TL8C = class(TObject)
  F4: PItemArr;
end;
TX = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: TL88;
  F8C: TL8C;
  Pad1: array[0..7] of Byte;
  F98: TK;
  Pad2: array[0..3] of Byte;
  FA0: Boolean;
  FA4: Single;
  FA8: Single;
  FAC: Single;
  FB0: Single;
  procedure sub_0088CA60(var T: Single; var V: TVec4);
end;
procedure dep_004A2DF4(const A, B: TVec4; var R: TVec4; T: Single);
implementation
function TL88.dep_00425DDC: Integer; begin Result := 0; end;
procedure dep_004A2DF4(const A, B: TVec4; var R: TVec4; T: Single); begin end;
procedure TX.sub_0088CA60(var T: Single; var V: TVec4);
var L: TL88; N, I, J: Integer; Cur, Prev: TItem; S: Single; PF: ^Single;
begin
  L := F88;
  N := L.dep_00425DDC - 1;
  if N < 0 then
    V := F98.F18
  else begin
    if N > 0 then begin
      I := -1;
      for J := 0 to N do
        if F8C.F4^[J].F14 < T then I := J;
      if I < N then Inc(I);
    end else I := 0;
    case I of
      0: begin
        Cur := F8C.F4^[I];
        S := T * Cur.F18;
        dep_004A2DF4(F98.F18, Cur.F10.F18, V, S);
      end;
    else
      Cur := F8C.F4^[I];
      Prev := F8C.F4^[I - 1];
      S := (T - Prev.F14) * Prev.F1C;
      dep_004A2DF4(Prev.F10.F18, Cur.F10.F18, V, S);
    end;
  end;
  if FA0 then begin
    PF := @FA4;
    V.X := (FA8 - V.X) * PF^ + V.X;
    V.Y := (FAC - V.Y) * PF^ + V.Y;
    V.Z := (FB0 - V.Z) * PF^ + V.Z;
  end;
end;
end.
