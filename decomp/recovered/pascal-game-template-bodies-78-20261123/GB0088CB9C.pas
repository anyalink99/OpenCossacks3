unit GB0088CB9C;
interface
type
TItem = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Boolean;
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
  function sub_0088CB9C(var T: Single; var V: Single): Boolean;
end;
function dep_004A2B6C(A, B, C: Single): Single;
implementation
function TL88.dep_00425DDC: Integer; begin Result := 0; end;
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
function TX.sub_0088CB9C(var T: Single; var V: Single): Boolean;
var L: TL88; N, I, J: Integer; Cur, Prev: TItem; S: Single;
begin
  L := F88;
  N := L.dep_00425DDC - 1;
  if N < 0 then
    Result := False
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
      Result := Cur.F24;
      if Result then begin
        S := T * Cur.F18;
        V := dep_004A2B6C(1, Cur.F20, S);
      end;
    end;
  else
    Cur := F8C.F4^[I];
    Prev := F8C.F4^[I - 1];
    Result := Cur.F24 or Prev.F24;
    if Result then begin
      S := (T - Prev.F14) * Prev.F1C;
      V := dep_004A2B6C(Prev.F20, Cur.F20, S);
    end;
  end;
  end;
end;
end.
