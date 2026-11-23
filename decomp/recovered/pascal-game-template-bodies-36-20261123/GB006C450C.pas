unit GB006C450C;
interface
type
TW006C450C_0 = ^TW006C450C_0R;
TW006C450C_1 = class;
TW006C450C_0R = record
  F0: Integer;
end;
TW006C450C_1 = class(TObject)

end;
TV006C450C = class(TObject) procedure sub_006C450C(A: Integer; B: Integer; S0: TW006C450C_1; S1: TW006C450C_0); end;
function dep_00402E7C(P0: TObject): Integer;
implementation
function dep_00402E7C(P0: TObject): Integer;
begin Result := 0; end;
procedure TV006C450C.sub_006C450C(A: Integer; B: Integer; S0: TW006C450C_1; S1: TW006C450C_0);
begin
  try
S1.F0 := dep_00402E7C(S0);
except

end;
end;
end.
