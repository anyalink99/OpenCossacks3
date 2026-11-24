unit GB005DCC9C;
interface
type
TV005DCC9C = class;
TW005DCC9C_1 = class;
TV005DCC9C = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(P0: Integer): TW005DCC9C_1;
  procedure sub_005DCC9C(A: Integer; var B: AnsiString);
end;
TW005DCC9C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
end;
implementation
function TV005DCC9C.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005DCC9C.dep_00425DE4(P0: Integer): TW005DCC9C_1;
begin Result := nil; end;
procedure TV005DCC9C.sub_005DCC9C(A: Integer; var B: AnsiString);
begin
  if (A < 0) or (A >= dep_00425DDC) then begin
B := '';
end else begin
B := dep_00425DE4(A).FC;
end;
end;
end.
