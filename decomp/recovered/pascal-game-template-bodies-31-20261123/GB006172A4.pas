unit GB006172A4;
interface
type
TV006172A4 = class;
TW006172A4_1 = class;
TV006172A4 = class(TObject)
  function dep_00617E80: Integer;
  function dep_00617E14(P0: Integer): Integer;
  procedure sub_006172A4(A: TW006172A4_1);
end;
TW006172A4_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
end;
procedure dep_00615F04(P0: Integer; P1: TObject);
implementation
function TV006172A4.dep_00617E80: Integer;
begin Result := 0; end;
function TV006172A4.dep_00617E14(P0: Integer): Integer;
begin Result := 0; end;
procedure TW006172A4_1.dep_0042C238(P0: Integer);
begin end;
procedure dep_00615F04(P0: Integer; P1: TObject);
begin end;
procedure TV006172A4.sub_006172A4(A: TW006172A4_1);
var L0: Integer; I1: Integer;
begin
  A.dep_0042C238(dep_00617E80);
  L0 := dep_00617E80;
  for I1 := 0 to (L0 - 1) do begin
dep_00615F04(dep_00617E14(I1), A);
end;
end;
end.
