unit GB006868E0;
interface
type
TW006868E0_0 = class;
TW006868E0_1 = class;
TW006868E0_2 = class;
TW006868E0_0 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW006868E0_1;
end;
TW006868E0_1 = class(TObject)
  procedure dep_005B6A34(const P0: AnsiString; P1: Integer);
end;
TW006868E0_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006868E0_0;
end;
TV006868E0 = class(TObject) procedure sub_006868E0(A: Integer; B: Integer; S0: Integer; S1: AnsiString); end;
function dep_00705944: TW006868E0_2;
implementation
procedure TW006868E0_1.dep_005B6A34(const P0: AnsiString; P1: Integer);
begin end;
function dep_00705944: TW006868E0_2;
begin Result := nil; end;
procedure TV006868E0.sub_006868E0(A: Integer; B: Integer; S0: Integer; S1: AnsiString);
begin
  dep_00705944.F4C.F6C.dep_005B6A34(S1, S0);
end;
end.
