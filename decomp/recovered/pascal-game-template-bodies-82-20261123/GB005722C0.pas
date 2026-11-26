unit GB005722C0;
interface
type
TF = procedure(S: Cardinal; P: Integer; V: Pointer); cdecl;
TX = class(TObject)
  procedure sub_005722C0(P: Cardinal);
end;
var
  dep_008FC848: ^Integer;
  dep_008FCB3C: ^Integer;
procedure dep_00570C78;
implementation
procedure dep_00570C78; begin end;
procedure TX.sub_005722C0(P: Cardinal);
var B, N, I: Integer;
begin
  if P = 0 then Exit;
  TF(dep_008FC848^ + 0)(P, $1015, @N);
  for I := 0 to N - 1 do begin
    TF(dep_008FCB3C^ + 0)(P, 1, @B);
    dep_00570C78;
  end;
end;
end.
