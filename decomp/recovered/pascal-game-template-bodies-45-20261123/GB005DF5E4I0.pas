unit GB005DF5E4I0;
interface
type
TW005DF5E4_0 = class;
TV005DF5E4 = class;
TW005DF5E4_2 = class;
TW005DF5E4_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV005DF5E4 = class(TObject)
  F4: TW005DF5E4_0;
  function dep_005DF5D0(P0: Integer): TW005DF5E4_2;
  function sub_005DF5E4(A: AnsiString; B: Integer): Integer;
end;
TW005DF5E4_2 = class(TObject)
  F4: Integer;
end;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
implementation
function TV005DF5E4.dep_005DF5D0(P0: Integer): TW005DF5E4_2;
begin Result := nil; end;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
begin Result := False; end;
function TV005DF5E4.sub_005DF5E4(A: AnsiString; B: Integer): Integer;
var I1: Integer;
begin
  Result := 0;
  for I1 := 0 to ((F4.FC) - 1) do begin
if dep_0040BE30(A, dep_005DF5D0(I1).F4) then begin
Result := Integer(dep_005DF5D0(I1));
end;
end;
end;
end.
