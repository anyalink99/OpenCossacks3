unit GB0076BF8C;
interface
type
TR8 = record A, B: Integer; end;
TQ = class(TObject)
  procedure dep_00863A38(P: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: Pointer;
  Pad1: array[0..$3A0-$2C4-1] of Byte;
  F3A0: Pointer;
  F3A4: Integer;
  procedure dep_0076C95C;
  function sub_0076BF8C(A, B: Integer; V: Integer; R: TR8): Boolean;
end;
implementation
procedure TQ.dep_00863A38(P: TObject); begin end;
procedure TX.dep_0076C95C; begin end;
function TX.sub_0076BF8C(A, B: Integer; V: Integer; R: TR8): Boolean;
begin
  F3A4 := V;
  if (F3A0 <> nil) and (F2C0 <> nil) then begin
    TQ(F2C0).dep_00863A38(TObject(F3A0));
    dep_0076C95C;
    Result := True;
  end else
    Result := False;
end;
end.
