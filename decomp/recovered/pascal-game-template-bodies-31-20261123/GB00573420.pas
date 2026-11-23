unit GB00573420;
interface
type
TV00573420 = class;
TW00573420_1 = class;
TW00573420_2 = class;
TV00573420 = class(TObject)
  function dep_00572EE0: Integer;
  function dep_00572DDC(P0: Integer): TW00573420_1;
  procedure sub_00573420;
end;
TW00573420_1 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW00573420_2;
end;
TW00573420_2 = class(TObject)
  procedure dep_00574144;
end;
implementation
function TV00573420.dep_00572EE0: Integer;
begin Result := 0; end;
function TV00573420.dep_00572DDC(P0: Integer): TW00573420_1;
begin Result := nil; end;
procedure TW00573420_2.dep_00574144;
begin end;
procedure TV00573420.sub_00573420;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00572EE0;
  for I1 := 0 to (L0 - 1) do begin
dep_00572DDC(I1).F34.dep_00574144;
end;
end;
end.
