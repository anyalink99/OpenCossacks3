unit GB005169B4;
interface
type
TV005169B4 = class;
TW005169B4_1 = class;
TW005169B4_2 = class;
TV005169B4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Byte;
  Pad1: array[0..2] of Byte;
  F18: TW005169B4_2;
  procedure dep_004CC5B4(P0: TObject);
  procedure sub_005169B4(A: TW005169B4_1);
end;
TW005169B4_1 = class(TObject)
  procedure dep_0042A020;
  function dep_0042955C: Integer;
end;
TW005169B4_2 = class(TObject)
  procedure dep_00515100(P0: TObject);
end;
implementation
procedure TV005169B4.dep_004CC5B4(P0: TObject);
begin end;
procedure TW005169B4_1.dep_0042A020;
begin end;
function TW005169B4_1.dep_0042955C: Integer;
begin Result := 0; end;
procedure TW005169B4_2.dep_00515100(P0: TObject);
begin end;
procedure TV005169B4.sub_005169B4(A: TW005169B4_1);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  F18.dep_00515100(A);
  F14 := A.dep_0042955C;
end;
end.
