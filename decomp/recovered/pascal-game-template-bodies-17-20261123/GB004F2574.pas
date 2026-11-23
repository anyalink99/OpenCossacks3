unit GB004F2574;
interface
type
TV004F2574 = class;
TW004F2574_1 = class;
TV004F2574 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW004F2574_1;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  procedure sub_004F2574;
end;
TW004F2574_1 = class(TObject)
  procedure dep_004ED22C;
end;
implementation
procedure TW004F2574_1.dep_004ED22C;
begin end;
procedure TV004F2574.sub_004F2574;
begin
  if F14 <= 0 then Exit;
  F14 := (F14 - 1);
  if F14 <> 0 then Exit;
  FC.dep_004ED22C;
end;
end.
