unit GB006BB36C;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW006BB36C_0 = class;
TW006BB36C_1 = class;
TW006BB36C_2 = class;
TW006BB36C_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BB36C_1;
end;
TW006BB36C_1 = class(TObject)
  function dep_007102A4: Integer;
end;
TW006BB36C_2 = class(TObject)

end;
TV006BB36C = class(TObject) procedure sub_006BB36C(A: Integer; B: Integer; S0: Integer); end;
var dep_00894E68: TD008986C0C;
function dep_008990CC(P0: TObject; P1: Integer): Boolean;
function dep_0089909C(P0: TObject): Integer;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
function dep_00705944: TW006BB36C_0;
procedure dep_008363F4(P0: Integer; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function TW006BB36C_1.dep_007102A4: Integer;
begin Result := 0; end;
function dep_008990CC(P0: TObject; P1: Integer): Boolean;
begin Result := False; end;
function dep_0089909C(P0: TObject): Integer;
begin Result := 0; end;
function dep_008990A4(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function dep_00705944: TW006BB36C_0;
begin Result := nil; end;
procedure dep_008363F4(P0: Integer; P1: Integer);
begin end;
procedure TV006BB36C.sub_006BB36C(A: Integer; B: Integer; S0: Integer);
var L0: TD008986C0;
begin
  L0 := dep_00894E68.dep_008986C0;
  if (dep_008990CC(L0, S0)) and (dep_0089909C(L0) > 0) then begin
dep_008363F4(dep_00705944.F4C.dep_007102A4, dep_008990A4(L0, 0));
end;
  L0.Free;
end;
end.
