unit GB007700D0r;
interface
type
TG = class(TObject)
  procedure dep_00863FD0(const A, B: AnsiString);
  procedure dep_00863A38(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TG;
  Pad1: array[0..$304-$2C4-1] of Byte;
  F304: TObject;
  procedure dep_0076C95C;
  procedure sub_007700D0(B: Boolean);
end;
implementation
procedure TG.dep_00863FD0(const A, B: AnsiString); begin end;
procedure TG.dep_00863A38(O: TObject); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.sub_007700D0(B: Boolean);
begin
  repeat

  if Assigned(F304) and Assigned(F2C0) then begin
    if B then
      F2C0.dep_00863FD0('Status', 'dot')
    else
      F2C0.dep_00863FD0('Status', 'rect');
    F2C0.dep_00863A38(F304);
    dep_0076C95C;

  end;
  until True;
end;
end.
