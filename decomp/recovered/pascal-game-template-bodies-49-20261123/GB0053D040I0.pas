unit GB0053D040I0;
interface
type
TV0053D040 = class;
TW0053D040_1 = class;
TW0053D040_2 = class;
TV0053D040 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW0053D040_1;
  procedure sub_0053D040(A: Integer; var B: AnsiString);
end;
TW0053D040_1 = class(TObject)
  function dep_0053C1F8(P0: Integer): TW0053D040_2;
end;
TW0053D040_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
end;
function dep_0053C20C(P0: TObject): Integer;
implementation
function TW0053D040_1.dep_0053C1F8(P0: Integer): TW0053D040_2;
begin Result := nil; end;
function dep_0053C20C(P0: TObject): Integer;
begin Result := 0; end;
procedure TV0053D040.sub_0053D040(A: Integer; var B: AnsiString);
begin
  if ((F4C) <> nil) and (A >= 0) and (A < dep_0053C20C((F4C))) then begin
B := F4C.dep_0053C1F8(A).F8;
end else begin
B := 'default';
end;
end;
end.
