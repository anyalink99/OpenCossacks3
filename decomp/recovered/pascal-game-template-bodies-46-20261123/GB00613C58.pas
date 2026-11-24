unit GB00613C58;
interface
type
TV00613C58 = class;
TW00613C58_1 = class;
TV00613C58 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: AnsiString;
  F14: AnsiString;
  procedure dep_004CC5B4(P0: TObject);
  procedure sub_00613C58(A: TW00613C58_1; B: Integer);
end;
TW00613C58_1 = class(TObject)
  procedure dep_0042A020;
  function dep_0042AD70: AnsiString;
  function dep_00429E48: Single;
end;
implementation
procedure TV00613C58.dep_004CC5B4(P0: TObject);
begin end;
procedure TW00613C58_1.dep_0042A020;
begin end;
function TW00613C58_1.dep_0042AD70: AnsiString;
begin Result := ''; end;
function TW00613C58_1.dep_00429E48: Single;
begin Result := 0; end;
procedure TV00613C58.sub_00613C58(A: TW00613C58_1; B: Integer);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  F10 := A.dep_0042AD70;
  F14 := A.dep_0042AD70;
  FC := A.dep_00429E48;
end;
end.
