unit GB0087A434;
interface
type
TV0087A434 = class;
TV0087A434 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..247] of Byte;
  F118: Integer;
  procedure dep_0087A3FC;
  procedure sub_0087A434;
end;
procedure dep_00412B18(var P0);
implementation
procedure TV0087A434.dep_0087A3FC;
begin end;
procedure dep_00412B18(var P0);
begin end;
procedure TV0087A434.sub_0087A434;
begin
  if F118 <> 0 then begin
F1C := 0;
dep_00412B18(F118);
end;
  dep_0087A3FC;
end;
end.
