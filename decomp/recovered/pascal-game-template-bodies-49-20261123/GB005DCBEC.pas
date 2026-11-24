unit GB005DCBEC;
interface
type
TV005DCBEC = class;
TW005DCBEC_1 = class;
TV005DCBEC = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(P0: Integer): TW005DCBEC_1;
  procedure sub_005DCBEC(A: Integer; var B: AnsiString);
end;
TW005DCBEC_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
implementation
function TV005DCBEC.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005DCBEC.dep_00425DE4(P0: Integer): TW005DCBEC_1;
begin Result := nil; end;
procedure TV005DCBEC.sub_005DCBEC(A: Integer; var B: AnsiString);
begin
  if (A < 0) or (A >= dep_00425DDC) then begin
B := '';
end else begin
B := dep_00425DE4(A).F10;
end;
end;
end.
