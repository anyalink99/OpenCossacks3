unit GB00869674;
//SYM TX.sub_00869674
interface
type
TS = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: Single;
  FCC: Integer;
  FD0: Single;
  FD4: TS;
  procedure dep_004CBB04(var D: Double);
  procedure sub_00869674(var D: Double);
end;
implementation
procedure TX.dep_004CBB04(var D: Double); begin end;
procedure TX.sub_00869674(var D: Double);
begin
  dep_004CBB04(D);
  if FCC <> 0 then begin
    FC8 := FC8 - D;
    if FC8 < 0 then begin
      if 2 in FD4 then
        FD4 := FD4 - [2]
      else
        FD4 := FD4 + [2];
      FC8 := FD0;
      if FCC > 0 then
        Dec(FCC);
    end;
  end;
end;
end.
