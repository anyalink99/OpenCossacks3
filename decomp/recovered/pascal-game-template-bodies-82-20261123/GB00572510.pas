unit GB00572510;
interface
type
TP1 = procedure(P: Pointer); cdecl;
TP2 = procedure(P: Pointer; B: Integer); cdecl;
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Integer;
  Pad1: Integer;
  F30: Int64;
  F38: Int64;
  Pad2: array[0..$328-$40-1] of Byte;
  F328: Boolean;
  Pad3: array[0..$334-$329-1] of Byte;
  F334: Boolean;
  F335: Boolean;
  procedure sub_00572510(P: Pointer);
end;
var
  dep_008FBFC8: ^Integer;
  dep_008FBA64: ^Integer;
implementation
procedure TX.sub_00572510(P: Pointer);
begin
  if P = nil then Exit;
  TP1(dep_008FBFC8^ + 0)(P);
  if F328 and not F334 and (F30 = F38) then begin
    TP2(dep_008FBA64^ + 0)(@F28, 0);
    F335 := True;
  end;
end;
end.
