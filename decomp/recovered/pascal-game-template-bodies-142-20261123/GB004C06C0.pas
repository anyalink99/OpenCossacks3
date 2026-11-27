unit GB004C06C0;
interface
type
TC = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TObject;
end;
TX = class(TObject)
  F4: TC;
  F8: TObject;
  procedure v00; virtual;
  function dep_04: TObject; virtual;
  procedure sub_004C06C0;
end;
threadvar
  dep_T00: array[0..1] of Integer;
  dep_T10: TC;
procedure dep_00424BA4(A: TObject; B: TObject);
implementation
procedure TX.v00; begin end;
function TX.dep_04: TObject; begin Result := nil; end;
procedure dep_00424BA4(A: TObject; B: TObject); begin end;
procedure TX.sub_004C06C0;
begin
  if (F8 = nil) and (dep_T10 <> nil) then begin
    F8 := dep_04;
    if F8 <> nil then begin
      F4 := dep_T10;
      dep_00424BA4(dep_T10.F30, Self);
    end;
  end;
end;
initialization
  dep_T00[0] := 0;
end.
