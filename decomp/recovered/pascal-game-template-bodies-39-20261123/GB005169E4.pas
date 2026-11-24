unit GB005169E4;
interface
type
TV005169E4 = class;
TW005169E4_1 = class;
TV005169E4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Byte;
  procedure dep_004C44E8;
  function dep_004CC5C8: TW005169E4_1;
  procedure dep_00516B70(P0: Byte; P1: Integer; P2: Integer);
  procedure sub_005169E4;
end;
TW005169E4_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Byte;
end;
implementation
procedure TV005169E4.dep_004C44E8;
begin end;
function TV005169E4.dep_004CC5C8: TW005169E4_1;
begin Result := nil; end;
procedure TV005169E4.dep_00516B70(P0: Byte; P1: Integer; P2: Integer);
begin end;
procedure TV005169E4.sub_005169E4;
begin
  dep_004C44E8;
  if (dep_004CC5C8.F1C and 16) <> 0 then Exit;
  dep_00516B70(F14, 0, 0);
end;
end.
