unit GB005472A8b;
interface
type
TBuf = class(TObject)
  procedure dep_0089DD90(P: Pointer);
end;
THold = class(TObject)
  F4: TBuf;
end;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: THold;
end;
PItems = ^TItems;
TItems = array[0..1000] of TItem;
TL = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: PItems;
end;
PRange = ^TRange;
TRange = record
  Pad0: array[0..$C-1] of Byte;
  FC: Single;
  Pad1: Single;
  F14: Single;
end;
TX = class(TObject)
  F4: PRange;
  F8: TL;
  function sub_005472A8(P: Pointer; X: Single): Integer;
end;
implementation
procedure TBuf.dep_0089DD90(P: Pointer); begin end;
function TX.sub_005472A8(P: Pointer; X: Single): Integer;
var R: PRange;
begin
  R := F4;
  if (X >= R.FC) and (X < R.F14) then begin
    Result := 0;
    F8.F8[Result].FC.F4.dep_0089DD90(P);
  end else
    Result := -1;
end;
end.
