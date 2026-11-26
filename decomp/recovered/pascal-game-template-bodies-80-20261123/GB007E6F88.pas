unit GB007E6F88;
interface
type
TL = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC, F10, F14, F18: Integer;
  F1C: Byte;
  function dep_00592BBC: Integer;
  procedure dep_00592B84;
  procedure dep_00592A34;
  function dep_00592B50(I: Integer): TObject;
end;
TW = class(TObject)
  Pad0: array[0..$C4-4-1] of Byte;
  FC4: TL;
end;
TR = class(TObject)
  function dep_00710228: TW;
end;
T1C = class(TObject)
  Pad0: array[0..$1C-4-1] of Byte;
  F1C: TR;
end;
TQ = class(TObject)
  procedure dep_007E6C28(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8, FC, F10, F14: Integer;
  F18: Byte;
  Pad1: array[0..2] of Byte;
  F1C: T1C;
  function dep_007E6E84: Integer;
  function dep_007E6E98(I: Integer): TQ;
  procedure sub_007E6F88;
end;
implementation
function TL.dep_00592BBC: Integer; begin Result := 0; end;
procedure TL.dep_00592B84; begin end;
procedure TL.dep_00592A34; begin end;
function TL.dep_00592B50(I: Integer): TObject; begin Result := nil; end;
function TR.dep_00710228: TW; begin Result := nil; end;
procedure TQ.dep_007E6C28(O: TObject); begin end;
function TX.dep_007E6E84: Integer; begin Result := 0; end;
function TX.dep_007E6E98(I: Integer): TQ; begin Result := nil; end;
procedure TX.sub_007E6F88;
var Q: TQ; L: TL; I: Integer;
begin
  if F1C <> nil then
  begin
    L := F1C.F1C.dep_00710228.FC4;
    if dep_007E6E84 <> L.dep_00592BBC then
    begin
      L.dep_00592B84;
      for I := 0 to dep_007E6E84 - 1 do
        L.dep_00592A34;
    end;
    for I := 0 to dep_007E6E84 - 1 do
    begin
      Q := dep_007E6E98(I);
      Q.dep_007E6C28(L.dep_00592B50(I));
    end;
    L.FC := F8;
    L.F10 := FC;
    L.F14 := F10;
    L.F18 := F14;
    L.F1C := F18;
  end;
end;
end.
