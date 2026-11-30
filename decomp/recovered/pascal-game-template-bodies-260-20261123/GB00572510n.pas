unit GB00572510n;
interface
uses GC00572510n;
type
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
implementation
procedure TX.sub_00572510(P: Pointer);
begin
  if P = nil then Exit;
  dep_00903518(P);
  if F328 and not F334 and (F30 = F38) then begin
    dep_009037EC(@F28, 0);
    F335 := True;
  end;
end;
end.
