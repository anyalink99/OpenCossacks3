unit GB0057222C_c;
//SYM TX.sub_0057222C
interface
type
TX = class(TObject)
  Pad0: array[0..$328-5] of Byte;
  F328: Boolean;
  Pad1: array[0..2] of Byte;
  F32C: Integer;
  procedure sub_0057222C;
end;
procedure dep_00570C78;
implementation
uses GC0057222Cc;
procedure dep_00570C78; begin end;
procedure TX.sub_0057222C;
begin
  if F328 then begin
    dep_00903538(2, @F32C);
    dep_00570C78;
  end;
end;
end.
