unit GB006841E4;
interface
type
TW006841E4_0 = class;
TW006841E4_1 = class;
TW006841E4_2 = class;
TW006841E4_3 = class;
TW006841E4_4 = class;
TW006841E4_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006841E4_1;
end;
TW006841E4_1 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW006841E4_2;
end;
TW006841E4_2 = class(TObject)
  function dep_005BAAA8: Integer;
  function dep_005BAA84(P0: Integer): TW006841E4_3;
end;
TW006841E4_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(P0: Integer); virtual;
end;
TW006841E4_4 = class(TObject)

end;
TV006841E4 = class(TObject) procedure sub_006841E4(A: Integer; B: Integer; S0: TW006841E4_4); end;
function dep_00705944: TW006841E4_0;
function dep_0070643C(P0: TObject; P1: TObject): Integer;
procedure dep_00895878(P0: TObject);
function dep_00895430(P0: TObject; const P1: AnsiString): Integer;
implementation
function TW006841E4_2.dep_005BAAA8: Integer;
begin Result := 0; end;
function TW006841E4_2.dep_005BAA84(P0: Integer): TW006841E4_3;
begin Result := nil; end;
procedure TW006841E4_3.V0;
begin end;
procedure TW006841E4_3.V1;
begin end;
procedure TW006841E4_3.V2;
begin end;
procedure TW006841E4_3.V3;
begin end;
procedure TW006841E4_3.V4(P0: Integer);
begin end;
function dep_00705944: TW006841E4_0;
begin Result := nil; end;
function dep_0070643C(P0: TObject; P1: TObject): Integer;
begin Result := 0; end;
procedure dep_00895878(P0: TObject);
begin end;
function dep_00895430(P0: TObject; const P1: AnsiString): Integer;
begin Result := 0; end;
procedure TV006841E4.sub_006841E4(A: Integer; B: Integer; S0: TW006841E4_4);
var L0: Integer; I1: Integer;
begin
  if dep_0070643C(dep_00705944, S0) = 0 then Exit;
  dep_00895878(S0);
  L0 := dep_00705944.F4C.F6C.dep_005BAAA8;
  for I1 := 0 to (L0 - 1) do begin
dep_00705944.F4C.F6C.dep_005BAA84(I1).V4(dep_00895430(S0, '*'));
end;
end;
end.
