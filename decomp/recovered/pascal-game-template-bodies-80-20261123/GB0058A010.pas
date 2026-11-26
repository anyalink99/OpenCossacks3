unit GB0058A010;
//M TX.sub_0058A010
interface
type
TE = class(TObject)
  Pad0: array[0..$40-$4-1] of Byte;
  F40: Byte;
  function dep_00587600(I: Integer): TE;
end;
T34 = class(TObject)
  function dep_00872EC8: Word;
  function dep_00872EE0: Word;
end;
T38 = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(I: Integer): TE;
end;
T3C = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: Single;
end;
TP = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: Integer;
  Pad1: array[0..$C8-$18-1] of Byte;
  FC8: Integer;
  FCC: Integer;
  FD0: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: T34;
  F38: T38;
  F3C: T3C;
  function dep_0058840C: TE;
  function dep_005882C0(I: Integer): TE;
  function dep_0058A9D4: TP;
  function sub_0058A010: Byte;
end;
implementation
function TE.dep_00587600(I: Integer): TE; begin Result := nil; end;
function T34.dep_00872EC8: Word; begin Result := 0; end;
function T34.dep_00872EE0: Word; begin Result := 0; end;
function T38.dep_00585A24: Integer; begin Result := 0; end;
function T38.dep_005859F0(I: Integer): TE; begin Result := nil; end;
function TX.dep_0058840C: TE; begin Result := nil; end;
function TX.dep_005882C0(I: Integer): TE; begin Result := nil; end;
function TX.dep_0058A9D4: TP; begin Result := nil; end;
function TX.sub_0058A010: Byte;
var P: TP;
begin
  if dep_0058840C <> nil then Result := dep_0058840C.F40
  else if F34 <> nil then
    Result := dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).F40
  else Result := 0;
  P := dep_0058A9D4;
  if (P <> nil) and (F3C.F28 > 0.5) then
    if (P.F14 >= 0) and (P.F14 < F38.dep_00585A24) then
      Result := F38.dep_005859F0(P.F14).F40
    else
      Result := dep_005882C0(P.FC8 - 1).dep_00587600(P.FD0).F40;
end;
end.
