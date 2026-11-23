unit GB007C4F50;
interface
type
TW007C4F50_0 = class;
TW007C4F50_1 = class;
TV007C4F50 = class;
TW007C4F50_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Boolean;
  Pad1: array[0..18] of Byte;
  F20: Byte;
end;
TW007C4F50_1 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW007C4F50_0;
end;
TV007C4F50 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007C4F50_1;
  procedure dep_007C4BA4(P0: TObject);
  procedure sub_007C4F50;
end;
implementation
procedure TV007C4F50.dep_007C4BA4(P0: TObject);
begin end;
procedure TV007C4F50.sub_007C4F50;
begin
  if not FC8.F28.FC then Exit;
  if FC8.F28.F20 = 3 then Exit;
  dep_007C4BA4(FC8.F28);
end;
end.
