unit GB00546120;
interface
type
TW00546120_0 = class;
TV00546120 = class;
TW00546120_2 = class;
TW00546120_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW00546120_2;
end;
TV00546120 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00546120_0;
  function sub_00546120(A: Integer; B: Integer): Integer;
end;
TW00546120_2 = class(TObject)
  F4: Integer;
end;
function dep_00547668(P0: TObject): Integer;
implementation
function TW00546120_0.dep_0089DF30(P0: Integer): TW00546120_2;
begin Result := nil; end;
function dep_00547668(P0: TObject): Integer;
begin Result := 0; end;
function TV00546120.sub_00546120(A: Integer; B: Integer): Integer;
var I1: Integer; L2: TW00546120_2;
begin
  Result := 0;
  for I1 := (FC.FC - 1) downto 0 do begin
L2 := FC.dep_0089DF30(I1);
if (A = L2.F4) and (dep_00547668(L2) = B) then begin
Result := Integer(L2);
Break;
end;
end;
end;
end.
