unit GB006AFA1C;
interface
type
TW006AFA1C_0 = class;
TW006AFA1C_2 = class;
TW006AFA1C_3 = class;
TW006AFA1C_4 = class;
TW006AFA1C_0 = class(TObject)

end;
TW006AFA1C_2 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006AFA1C_3;
end;
TW006AFA1C_3 = class(TObject)
  function dep_00710270: Integer;
end;
TW006AFA1C_4 = class(TObject)

end;
TV006AFA1C = class(TObject) procedure sub_006AFA1C(A: Integer; B: Integer; S0: TW006AFA1C_4); end;
function dep_004C32FC(P0: TObject; P1: Word; P2: Integer): TW006AFA1C_0;
function dep_00705944: TW006AFA1C_2;
procedure dep_007AA644(P0: Integer; P1: TObject);
implementation
function TW006AFA1C_3.dep_00710270: Integer;
begin Result := 0; end;
function dep_004C32FC(P0: TObject; P1: Word; P2: Integer): TW006AFA1C_0;
begin Result := nil; end;
function dep_00705944: TW006AFA1C_2;
begin Result := nil; end;
procedure dep_007AA644(P0: Integer; P1: TObject);
begin end;
procedure TV006AFA1C.sub_006AFA1C(A: Integer; B: Integer; S0: TW006AFA1C_4);
var L4: TW006AFA1C_0;
begin
  L4 := dep_004C32FC(S0, 65535, 0);
  try
dep_007AA644(dep_00705944.F4C.dep_00710270, L4);
finally
L4.Free;
end;
end;
end.
