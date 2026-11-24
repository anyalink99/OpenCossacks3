unit GB007E9EC8;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW007E9EC8_0 = class;
TW007E9EC8_2 = class;
TV007E9EC8 = class;
TW007E9EC8_4 = class;
TW007E9EC8_0 = class(TObject)

end;
TW007E9EC8_2 = class(TObject)

end;
TV007E9EC8 = class(TObject)
  procedure dep_00425D38;
  function dep_007E9D9C: Integer;
  procedure sub_007E9EC8(A: Integer);
end;
TW007E9EC8_4 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
procedure dep_0089917C(P0: TObject; P1: Integer);
function dep_0089909C(P0: TObject): Integer;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
function dep_008959B0(P0: TObject): Integer;
function dep_00895D5C(P0: TObject; P1: Integer): Integer;
procedure dep_007E9058(P0: TObject; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
procedure TV007E9EC8.dep_00425D38;
begin end;
function TV007E9EC8.dep_007E9D9C: Integer;
begin Result := 0; end;
procedure dep_0089917C(P0: TObject; P1: Integer);
begin end;
function dep_0089909C(P0: TObject): Integer;
begin Result := 0; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function dep_008959F8(P0: Integer; const P1: AnsiString): Integer;
begin Result := 0; end;
function dep_008959B0(P0: TObject): Integer;
begin Result := 0; end;
function dep_00895D5C(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
procedure dep_007E9058(P0: TObject; P1: Integer);
begin end;
procedure TV007E9EC8.sub_007E9EC8(A: Integer);
var S4: TW007E9EC8_0; L0: TW007E9EC8_2; L1: Integer; I2: Integer; L3: TW007E9EC8_4;
begin
  S4 := TW007E9EC8_0(dep_00894E68.dep_008986C0);
  dep_0089917C(S4, A);
  if dep_0089909C(S4) = 0 then Exit;
  L0 := TW007E9EC8_2(dep_008959F8(dep_008990A4(S4, 0), 'LightPatterns'));
  if L0 = nil then Exit;
  dep_00425D38;
  L1 := dep_008959B0(L0);
  for I2 := 0 to (L1 - 1) do begin
L3 := TW007E9EC8_4(dep_007E9D9C);
dep_007E9058(L3, dep_00895D5C(L0, I2));
end;
  S4.Free;
end;
end.
