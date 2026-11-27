unit GB004F4280;
interface
type
TE = class(TObject)
  Pad: array[4..$17] of Byte;
  F18: array of Integer;
end;
TGL = class(TObject)
  Pad: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TE;
end;
TX = class(TObject)
  procedure sub_004F4280;
end;
var dep_00902ED4: TGL;
implementation
function TGL.dep_00424D50(I: Integer): TE; begin Result := nil; end;
procedure TX.sub_004F4280;
var SA: Pointer absolute Self; I, L: Integer; E: TE;
begin
  for I := 0 to dep_00902ED4.F8 - 1 do begin
    E := dep_00902ED4.dep_00424D50(I);
    L := Length(E.F18);
    SetLength(E.F18, L + 1);
    E.F18[L] := Integer(Self);
  end;
end;
end.
