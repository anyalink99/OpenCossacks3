unit GB00589D88;
interface
type
TB = class(TObject)
  Pad: array[0..$3B-4] of Byte;
  F3C: Byte;
  function dep_00587600(W: Integer): TB;
end;
TR = class(TObject)
  Pad: array[0..$13-4] of Byte;
  F14: Integer;
  Pad2: array[0..$C7-$18] of Byte;
  FC8: Integer;
  FCC: Integer;
  FD0: Integer;
end;
TQ = class(TObject)
  function dep_00872EC8: Word;
  function dep_00872EE0: Word;
end;
TS = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(I: Integer): TB;
end;
TF = class(TObject)
  Pad: array[0..$27-4] of Byte;
  F28: Single;
end;
TX = class(TObject)
  Pad: array[0..$33-4] of Byte;
  F34: TQ;
  F38: TS;
  F3C: TF;
  function dep_0058840C: TB;
  function dep_005882C0(I: Integer): TB;
  function dep_0058A9D4: TR;
  function sub_00589D88: Byte;
end;
implementation
function TB.dep_00587600(W: Integer): TB; begin Result := nil; end;
function TQ.dep_00872EC8: Word; begin Result := 0; end;
function TQ.dep_00872EE0: Word; begin Result := 0; end;
function TS.dep_00585A24: Integer; begin Result := 0; end;
function TS.dep_005859F0(I: Integer): TB; begin Result := nil; end;
function TX.dep_0058840C: TB; begin Result := nil; end;
function TX.dep_005882C0(I: Integer): TB; begin Result := nil; end;
function TX.dep_0058A9D4: TR; begin Result := nil; end;
function TX.sub_00589D88: Byte;
var R: TR;
begin
  if dep_0058840C <> nil then
    Result := dep_0058840C.F3C
  else if F34 <> nil then
    Result := dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).F3C
  else
    Result := 0;
  R := dep_0058A9D4;
  if (R <> nil) and (F3C.F28 > 0.5) then
    if (R.F14 >= 0) and (R.F14 < F38.dep_00585A24) then
      Result := F38.dep_005859F0(R.F14).F3C
    else
      Result := dep_005882C0(R.FC8 - 1).dep_00587600(R.FD0).F3C;
end;
end.
