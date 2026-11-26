unit GB0073A744;
interface
type
T58 = class(TObject)
  function dep_00863C3C(P: Integer): Integer;
  procedure dep_00863A38(P: Integer);
  procedure dep_00863984;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Pointer;
  Pad1: array[0..$58-$48-1] of Byte;
  F58: T58;
  procedure sub_0073A744;
end;
implementation
function T58.dep_00863C3C(P: Integer): Integer; begin Result := 0; end;
procedure T58.dep_00863A38(P: Integer); begin end;
procedure T58.dep_00863984; begin end;
procedure TX.sub_0073A744;
begin
  if (F44 <> nil) and (F58 <> nil) and (F58.dep_00863C3C(Integer(F44)) <> -1) then begin
    F58.dep_00863A38(Integer(F44));
    F58.dep_00863984;
  end;
end;
end.
