unit GB00761AC0;
interface
type
TV00761AC0 = class;
TW00761AC0_1 = class;
TW00761AC0_2 = class;
TV00761AC0 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00761A98(P0: Integer): TW00761AC0_1;
  function sub_00761AC0(A: AnsiString; B: Integer): Integer;
end;
TW00761AC0_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00761AC0_2;
end;
TW00761AC0_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV00761AC0.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00761AC0.dep_00761A98(P0: Integer): TW00761AC0_1;
begin Result := nil; end;
function TW00761AC0_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00761AC0.sub_00761AC0(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_00761A98(I1).F10.dep_0040BE30(A) then begin
Result := Integer(dep_00761A98(I1));
Break;
end;
end;
end;
end.
