unit GB00567EFC;
interface
type
TV00567EFC = class;
TW00567EFC_1 = class;
TV00567EFC = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  function dep_00425DDC: Integer;
  function dep_00567E34(P0: Integer): TW00567EFC_1;
  procedure sub_00567EFC(A: Integer);
end;
TW00567EFC_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
end;
procedure dep_00567B08(P0: TObject; P1: Integer);
implementation
function TV00567EFC.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00567EFC.dep_00567E34(P0: Integer): TW00567EFC_1;
begin Result := nil; end;
procedure dep_00567B08(P0: TObject; P1: Integer);
begin end;
procedure TV00567EFC.sub_00567EFC(A: Integer);
var L0: Integer; I1: Integer;
begin
  if A = F1C then Exit;
  F1C := A;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
dep_00567B08(dep_00567E34(I1), dep_00567E34(I1).F18);
end;
end;
end.
