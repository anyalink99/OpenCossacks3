unit GB005656E8d;
interface
type
TT = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$68-$C-1] of Byte;
  F68: Integer;
end;
TE = class(TObject)
  function dep_005622DC(A: Integer; P: Integer): TT;
end;
TArr = array[0..0] of TE;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
end;
TX = class(TObject)
  Pad0: array[0..$14C-5] of Byte;
  F14C: Integer;
  F150: Integer;
  F154: Integer;
  F158: TL;
  F15C: Integer;
  F160: Integer;
  F164: Integer;
  F168: Integer;
  F16C: Integer;
  F170: TT;
  procedure sub_005656E8(P: Integer);
end;
implementation
function TE.dep_005622DC(A: Integer; P: Integer): TT; begin Result := nil; end;
procedure TX.sub_005656E8(P: Integer);
var T: TT; D: Integer;
begin
  F170 := F158.F8^[F15C].dep_005622DC(F160, P);
  F160 := F170.F8;
  F14C := F170.F68;
end;
end.
