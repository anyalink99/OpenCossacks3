unit GB0053CFF8I0;
interface
type
TV0053CFF8 = class;
TW0053CFF8_1 = class;
TW0053CFF8_2 = class;
TV0053CFF8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..63] of Byte;
  F4C: TW0053CFF8_1;
  procedure sub_0053CFF8(A: Integer; var B: AnsiString);
end;
TW0053CFF8_1 = class(TObject)
  function dep_0053C1F8(P0: Integer): TW0053CFF8_2;
end;
TW0053CFF8_2 = class(TObject)
  F4: AnsiString;
end;
function dep_0053C20C(P0: TObject): Integer;
implementation
function TW0053CFF8_1.dep_0053C1F8(P0: Integer): TW0053CFF8_2;
begin Result := nil; end;
function dep_0053C20C(P0: TObject): Integer;
begin Result := 0; end;
procedure TV0053CFF8.sub_0053CFF8(A: Integer; var B: AnsiString);
begin
  if ((F4C) <> nil) and (A >= 0) and (A < dep_0053C20C((F4C))) then begin
B := F4C.dep_0053C1F8(A).F4;
end else begin
B := F8;
end;
end;
end.
