unit GB00860358;
interface
type
TV00860358 = class;
TW00860358_1 = class;
TW00860358_2 = class;
TV00860358 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0086032C(P0: Integer): TW00860358_1;
  function sub_00860358(A: AnsiString; B: Integer): Integer;
end;
TW00860358_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00860358_2;
end;
TW00860358_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV00860358.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00860358.dep_0086032C(P0: Integer): TW00860358_1;
begin Result := nil; end;
function TW00860358_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00860358.sub_00860358(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_0086032C(I1).FC.dep_0040BE30(A) then begin
Result := Integer(dep_0086032C(I1));
Break;
end;
end;
end;
end.
