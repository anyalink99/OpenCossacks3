unit GB004C3DC0;
interface
type
TV004C3DC0 = class;
TW004C3DC0_1 = class;
TW004C3DC0_2 = class;
TV004C3DC0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: TObject); virtual;
  procedure sub_004C3DC0(A: TW004C3DC0_1);
end;
TW004C3DC0_1 = class(TObject)
  function dep_0040D1C0: AnsiString;
  function dep_004C32FC(P0: Word; P1: Integer): TW004C3DC0_2;
end;
TW004C3DC0_2 = class(TObject)

end;
implementation
procedure TV004C3DC0.V0;
begin end;
procedure TV004C3DC0.V1;
begin end;
procedure TV004C3DC0.V2;
begin end;
procedure TV004C3DC0.V3;
begin end;
procedure TV004C3DC0.V4;
begin end;
procedure TV004C3DC0.V5;
begin end;
procedure TV004C3DC0.V6;
begin end;
procedure TV004C3DC0.V7;
begin end;
procedure TV004C3DC0.V8(P0: TObject);
begin end;
function TW004C3DC0_1.dep_0040D1C0: AnsiString;
begin Result := ''; end;
function TW004C3DC0_1.dep_004C32FC(P0: Word; P1: Integer): TW004C3DC0_2;
begin Result := nil; end;
procedure TV004C3DC0.sub_004C3DC0(A: TW004C3DC0_1);
var L4: TW004C3DC0_2;
begin
  F8 := A.dep_0040D1C0;
  L4 := A.dep_004C32FC(64, 0);
  try
V8(L4);
finally
L4.Free;
end;
end;
end.
