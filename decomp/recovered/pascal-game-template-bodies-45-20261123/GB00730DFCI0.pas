unit GB00730DFCI0;
interface
type
TV00730DFC = class;
TW00730DFC_1 = class;
TW00730DFC_2 = class;
TV00730DFC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_00730D6C(P0: Integer): TW00730DFC_1;
  function sub_00730DFC(A: AnsiString; B: Integer): Integer;
end;
TW00730DFC_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00730DFC_2;
end;
TW00730DFC_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV00730DFC.dep_00730D6C(P0: Integer): TW00730DFC_1;
begin Result := nil; end;
function TW00730DFC_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00730DFC.sub_00730DFC(A: AnsiString; B: Integer): Integer;
var I1: Integer;
begin
  Result := -1;
  for I1 := 0 to ((FC) - 1) do begin
if dep_00730D6C(I1).F1C.dep_0040BE30(A) then begin
Result := I1;
Break;
end;
end;
end;
end.
