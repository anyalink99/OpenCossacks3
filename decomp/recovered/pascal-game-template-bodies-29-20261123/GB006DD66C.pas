unit GB006DD66C;
interface
type
TW006DD66C_0 = class;
TW006DD66C_1 = class;
TW006DD66C_0 = class(TObject)

end;
TW006DD66C_1 = class(TObject)

end;
TV006DD66C = class(TObject) procedure sub_006DD66C(A: Integer; B: Integer; S0: TW006DD66C_1); end;
function dep_006D87EC(P0: TObject): TW006DD66C_0;
implementation
function dep_006D87EC(P0: TObject): TW006DD66C_0;
begin Result := nil; end;
procedure TV006DD66C.sub_006DD66C(A: Integer; B: Integer; S0: TW006DD66C_1);
var T0: TW006DD66C_0;
begin
  T0 := dep_006D87EC(S0);
  if T0 = nil then Exit;
  T0.Destroy;
end;
end.
