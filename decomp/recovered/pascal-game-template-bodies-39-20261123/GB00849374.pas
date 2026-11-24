unit GB00849374;
interface
type
TV00849374 = class;
TW00849374_1 = class;
TW00849374_2 = class;
TV00849374 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00849334(P0: Integer): TW00849374_1;
  function sub_00849374(A: Integer): Integer;
end;
TW00849374_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00849374_2;
end;
TW00849374_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TV00849374.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00849374.dep_00849334(P0: Integer): TW00849374_1;
begin Result := nil; end;
function TW00849374_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV00849374.sub_00849374(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_00849334(I1).FC.dep_0040BE30(A) then begin
Result := Integer(dep_00849334(I1));
Break;
end;
end;
end;
end.
