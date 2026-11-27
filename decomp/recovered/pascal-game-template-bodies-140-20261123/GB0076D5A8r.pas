unit GB0076D5A8r;
{$G+}
interface
uses GC0076D5A8;
type
TQ = class(TObject)
  procedure dep_00863A38(P: Pointer);
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TQ;
  Pad1: array[0..$32C-$2C4-1] of Byte;
  F32C: Pointer;
  procedure dep_0076C95C;
  procedure sub_0076D5A8(P: TObject; V: Integer);
end;
implementation
procedure TQ.dep_00863A38(P: Pointer); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.sub_0076D5A8(P: TObject; V: Integer);
begin
repeat
  if (F32C <> nil) and (F2C0 <> nil) then begin
    dep_009048F4 := V;
    dep_009048F0 := 39;
    F2C0.dep_00863A38(F32C);
    dep_0076C95C;
  end;
until True;
end;
end.
