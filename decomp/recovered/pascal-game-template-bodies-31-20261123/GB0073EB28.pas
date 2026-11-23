unit GB0073EB28;
interface
type
TV0073EB28 = class;
TW0073EB28_1 = class;
TV0073EB28 = class(TObject)
  F4: TW0073EB28_1;
  Pad0: array[0..79] of Byte;
  F58: Single;
  procedure dep_0073DBDC(P0: Byte);
  procedure sub_0073EB28(A: Integer; B: Integer; S0: Single);
end;
TW0073EB28_1 = class(TObject)
  function dep_00710280: Integer;
end;
function dep_007A5D2C(P0: Integer): Single;
implementation
procedure TV0073EB28.dep_0073DBDC(P0: Byte);
begin end;
function TW0073EB28_1.dep_00710280: Integer;
begin Result := 0; end;
function dep_007A5D2C(P0: Integer): Single;
begin Result := 0; end;
procedure TV0073EB28.sub_0073EB28(A: Integer; B: Integer; S0: Single);
begin
  dep_0073DBDC(4);
  F58 := (dep_007A5D2C(F4.dep_00710280) + S0);
end;
end.
