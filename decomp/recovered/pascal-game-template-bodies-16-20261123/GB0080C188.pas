unit GB0080C188;
interface
type
TV0080C188 = class;
TV0080C188 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  procedure dep_0080C1A4;
  procedure sub_0080C188;
end;
procedure dep_00412B18(var P0);
implementation
procedure TV0080C188.dep_0080C1A4;
begin end;
procedure dep_00412B18(var P0);
begin end;
procedure TV0080C188.sub_0080C188;
begin
  if F20 = 0 then Exit;
  dep_0080C1A4;
  dep_00412B18(F20);
end;
end.
