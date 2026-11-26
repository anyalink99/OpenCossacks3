unit GB0073A7E0;
interface
type
TL = class(TObject)
  function dep_00863C3C(P: TObject): Integer;
  procedure dep_00863A38(P: TObject);
  procedure dep_00863984;
end;
TX = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Pointer;
  F54: Integer;
  F58: TL;
  procedure sub_0073A7E0;
end;
implementation
function TL.dep_00863C3C(P: TObject): Integer; begin Result := 0; end;
procedure TL.dep_00863A38(P: TObject); begin end;
procedure TL.dep_00863984; begin end;
procedure TX.sub_0073A7E0;
begin
  if (F50 <> nil) and (F58 <> nil) and (F58.dep_00863C3C(TObject(F50)) <> -1) then begin
    F58.dep_00863A38(TObject(F50));
    F58.dep_00863984;
  end;
end;
end.
