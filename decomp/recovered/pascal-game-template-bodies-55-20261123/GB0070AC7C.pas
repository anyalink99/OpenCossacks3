unit GB0070AC7C;
interface
type
TW0070AC7C_0 = class;
TV0070AC7C = class;
TW0070AC7C_0 = class(TObject)

end;
TV0070AC7C = class(TObject)
  function dep_0070653C(P0: Integer; P1: Integer): TW0070AC7C_0;
  procedure sub_0070AC7C(A: Integer);
end;
const dep_0070AC9C: Integer = 128;
procedure dep_0051D464(P0: TObject);
implementation
function TV0070AC7C.dep_0070653C(P0: Integer; P1: Integer): TW0070AC7C_0;
begin Result := nil; end;
procedure dep_0051D464(P0: TObject);
begin end;
procedure TV0070AC7C.sub_0070AC7C(A: Integer);
var L0: TW0070AC7C_0;
begin
  L0 := dep_0070653C(A, dep_0070AC9C);
  dep_0051D464(L0);
  L0.Free;
end;
end.
