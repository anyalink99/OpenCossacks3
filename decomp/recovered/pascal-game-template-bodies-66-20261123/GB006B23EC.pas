unit GB006B23EC;
interface
type
TW006B23EC_0 = class;
TW006B23EC_1 = class;
TW006B23EC_2 = class;
TW006B23EC_3 = class;
TW006B23EC_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006B23EC_2;
end;
TW006B23EC_1 = class(TObject)

end;
TW006B23EC_2 = class(TObject)
  Pad0: array[0..355] of Byte;
  F168: TW006B23EC_3;
end;
TW006B23EC_3 = class(TObject)
  procedure dep_00747A50(const P0: AnsiString);
end;
TV006B23EC = class(TObject) procedure sub_006B23EC(A: Integer; B: Integer; S0: Integer); end;
function dep_00705944: TW006B23EC_0;
function dep_00706090(P0: TObject; P1: Integer): Integer;
function dep_007C7D48(P0: TObject): AnsiString;
implementation
procedure TW006B23EC_3.dep_00747A50(const P0: AnsiString);
begin end;
function dep_00705944: TW006B23EC_0;
begin Result := nil; end;
function dep_00706090(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function dep_007C7D48(P0: TObject): AnsiString;
begin Result := ''; end;
procedure TV006B23EC.sub_006B23EC(A: Integer; B: Integer; S0: Integer);
var L0: TW006B23EC_1;
begin
  if dep_00705944.F4C = nil then Exit;
  L0 := TW006B23EC_1(dep_00706090(dep_00705944, S0));
  if L0 = nil then Exit;
  dep_00705944.F4C.F168.dep_00747A50(dep_007C7D48(L0));
end;
end.
