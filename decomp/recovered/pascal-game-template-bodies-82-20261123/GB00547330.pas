unit GB00547330;
interface
type
TLst = class(TObject)
  procedure dep_0089DD90(P: TObject);
end;
TQ = class(TObject)
  F4: TLst;
end;
TE = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TQ;
end;
TE2 = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Boolean;
end;
TArr = array[0..0] of TE;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
end;
TArr2 = array[0..0] of TE2;
PArr2 = ^TArr2;
TL2 = class(TObject)
  F4: Integer;
  F8: PArr2;
end;
TR = class(TObject)
  F4: TL2;
  Pad0: array[0..$1C-9] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TX = class(TObject)
  F4: TR;
  F8: TL;
  function sub_00547330(P: TObject; A: Single): Integer;
end;
implementation
procedure TLst.dep_0089DD90(P: TObject); begin end;
function TX.sub_00547330(P: TObject; A: Single): Integer;
var L: TR;
begin
  L := F4;
  if (A >= L.F1C) and (A < L.F24) then begin
    Result := 0;
    if not L.F4.F8^[Result].F11 then
      F8.F8^[Result].F10.F4.dep_0089DD90(P);
  end else
    Result := -1;
end;
end.
