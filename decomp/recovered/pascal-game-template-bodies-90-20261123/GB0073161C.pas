unit GB0073161C;
interface
type
TC = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TB = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: Integer;
  function dep_00730B70(K: Integer): TC;
end;
TL = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: Integer;
  function dep_00730D6C(J: Integer): TB;
end;
TE = class(TObject)
  Pad: array[0..$1B-4] of Byte;
  F1C: TL;
end;
TW = class(TObject)
  function dep_0072F904(N: Integer): Integer;
end;
TV = class(TObject)
  F4: Integer;
  F8: TW;
end;
TU = class(TObject)
  Pad: array[0..$1A7-4] of Byte;
  F1A8: TV;
end;
TX = class(TObject)
  Pad: array[0..$17-4] of Byte;
  F18: TU;
  function dep_00425DDC: Integer;
  function dep_00731360(I: Integer): TE;
  procedure sub_0073161C;
end;
implementation
function TB.dep_00730B70(K: Integer): TC; begin Result := nil; end;
function TL.dep_00730D6C(J: Integer): TB; begin Result := nil; end;
function TW.dep_0072F904(N: Integer): Integer; begin Result := 0; end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00731360(I: Integer): TE; begin Result := nil; end;
procedure TX.sub_0073161C;
var I, J, K: Integer; L: TL;
begin
  for I := 0 to dep_00425DDC - 1 do
  begin
    L := dep_00731360(I).F1C;
    for J := 0 to L.FC - 1 do
      for K := 0 to L.dep_00730D6C(J).FC - 1 do
        L.dep_00730D6C(J).dep_00730B70(K).F8 := F18.F1A8.F8.dep_0072F904(L.dep_00730D6C(J).dep_00730B70(K).F4);
  end;
end;
end.
