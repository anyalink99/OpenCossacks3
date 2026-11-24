unit GB00572F90;
interface
type
TW00572F90_0 = class;
TW00572F90_1 = class;
TW00572F90_2 = class;
TW00572F90_3 = class;
TW00572F90_0 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00572DDC(P0: Integer): TW00572F90_2;
end;
TW00572F90_1 = class(TObject)
  function dep_0040BD3C: AnsiString;
end;
TW00572F90_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00572F90_3;
end;
TW00572F90_3 = class(TObject)
  function dep_0040BD3C: AnsiString;
end;
function dep_0040BDDC(const P0: AnsiString; const P1: AnsiString): Integer;
function sub_00572F90(A: TW00572F90_0; B: TW00572F90_1): Integer;
implementation
function TW00572F90_0.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00572F90_0.dep_00572DDC(P0: Integer): TW00572F90_2;
begin Result := nil; end;
function TW00572F90_1.dep_0040BD3C: AnsiString;
begin Result := ''; end;
function TW00572F90_3.dep_0040BD3C: AnsiString;
begin Result := ''; end;
function dep_0040BDDC(const P0: AnsiString; const P1: AnsiString): Integer;
begin Result := 0; end;
function sub_00572F90(A: TW00572F90_0; B: TW00572F90_1): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := A.dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_0040BDDC(A.dep_00572DDC(I1).F10.dep_0040BD3C, B.dep_0040BD3C) = 0 then begin
Result := Integer(A.dep_00572DDC(I1));
Break;
end;
end;
end;
end.
