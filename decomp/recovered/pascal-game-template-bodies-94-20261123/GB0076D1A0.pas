unit GB0076D1A0;
interface
type
TL = class(TObject)
  procedure dep_00863A38(P: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TL;
  Pad1: array[0..$328-$2C4-1] of Byte;
  F328: Pointer;
  procedure dep_0076C95C;
  procedure sub_0076D1A0;
end;
implementation
procedure TL.dep_00863A38(P: TObject); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.sub_0076D1A0;
begin
  if (F328 <> nil) and (F2C0 <> nil) then begin
    F2C0.dep_00863A38(TObject(F328));
    dep_0076C95C;
  end;
end;
end.
