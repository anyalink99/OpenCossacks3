unit GB00615150;
interface
type
TIt = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TObject;
  Pad1: array[0..$38-$C-1] of Byte;
  F38: Integer;
end;
T21C = class(TObject)
  function dep_00425DDC: Integer;
end;
TL = class(TObject)
  Pad0: array[0..$21C-4-1] of Byte;
  F21C: T21C;
  procedure dep_00774644(A: Integer);
  function dep_007745D0: Integer;
  function dep_007745B0(I: Integer): TIt;
end;
TW = class(TObject)
  Pad0: array[0..$2BC-4-1] of Byte;
  F2BC: TL;
end;
TG = class(TObject)
  function dep_00710248: TW;
end;
PG = ^TG;
TX = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: Boolean;
  Pad1: array[0..$14-$D-1] of Byte;
  F14: Integer;
  F18: Integer;
  function dep_006150DC: TIt;
  function dep_004CC5C8: TObject;
  procedure sub_00615150(N: Integer);
end;
var dep_008FC414: PG;
implementation
function T21C.dep_00425DDC: Integer; begin Result := 0; end;
procedure TL.dep_00774644(A: Integer); begin end;
function TL.dep_007745D0: Integer; begin Result := 0; end;
function TL.dep_007745B0(I: Integer): TIt; begin Result := nil; end;
function TG.dep_00710248: TW; begin Result := nil; end;
function TX.dep_006150DC: TIt; begin Result := nil; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TX.sub_00615150(N: Integer);
var L: TL; It: TIt;
begin
  L := dep_008FC414^.dep_00710248.F2BC;
  It := dep_006150DC;
  if It <> nil then
    L.dep_00774644(F18);
  if (N >= 0) and (N < L.dep_007745D0) then
  begin
    F18 := N;
    It := L.dep_007745B0(F18);
    if It <> nil then
    begin
      It.F8 := dep_004CC5C8;
      if (F14 >= 0) and (F14 < L.F21C.dep_00425DDC) then
        It.F38 := F14
      else
        F14 := It.F38;
      FC := True;
    end;
  end
  else
    F18 := -1;
end;
end.
