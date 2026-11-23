unit GB0057C5C8;
interface
type
TV0057C5C8 = class;
TW0057C5C8_1 = class;
TV0057C5C8 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW0057C5C8_1;
  Pad1: array[0..3] of Byte;
  F3C: Byte;
  Pad2: array[0..6] of Byte;
  F44: Integer;
  procedure dep_0057C260;
  procedure sub_0057C5C8(A: Integer);
end;
TW0057C5C8_1 = class(TObject)
  procedure dep_0048FA58(P0: Integer);
  procedure dep_00579EF0;
end;
implementation
procedure TV0057C5C8.dep_0057C260;
begin end;
procedure TW0057C5C8_1.dep_0048FA58(P0: Integer);
begin end;
procedure TW0057C5C8_1.dep_00579EF0;
begin end;
procedure TV0057C5C8.sub_0057C5C8(A: Integer);
begin
  F44 := A;
  if F3C <> 1 then Exit;
  F34.dep_0048FA58(F44);
  F34.dep_00579EF0;
  dep_0057C260;
end;
end.
