unit GB005722C0_c;
interface
type
TX = class(TObject)
  procedure sub_005722C0(P: Cardinal);
end;
procedure dep_00570C78;
implementation
uses GC005722C0c;
procedure dep_00570C78; begin end;
procedure TX.sub_005722C0(P: Cardinal);
var B, N, I: Integer;
begin
  if P = 0 then Exit;
  dep_009034F8(P, $1015, @N);
  for I := 0 to N - 1 do begin
    dep_00903534(P, 1, @B);
    dep_00570C78;
  end;
end;
end.
