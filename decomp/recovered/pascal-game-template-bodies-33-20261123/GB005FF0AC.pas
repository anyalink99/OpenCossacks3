unit GB005FF0AC;
interface
type
TW005FF0AC_0 = class;
TW005FF0AC_1 = class;
TW005FF0AC_0 = class(TObject)

end;
TW005FF0AC_1 = class(TObject)

end;
TV005FF0AC = class(TObject) procedure sub_005FF0AC(A: Integer; B: Integer; S0: TW005FF0AC_1; S1: Integer); end;
function dep_00705944: Integer;
function dep_00705DF4(P0: Integer): Integer;
procedure dep_00405498(var P0; P1: Integer);
function dep_005999B0(P0: Integer; const P1: AnsiString): Integer;
function dep_0084709C(P0: TObject): Integer;
procedure dep_00597F8C(P0: TObject; P1: Integer);
implementation
function dep_00705944: Integer;
begin Result := 0; end;
function dep_00705DF4(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00405498(var P0; P1: Integer);
begin end;
function dep_005999B0(P0: Integer; const P1: AnsiString): Integer;
begin Result := 0; end;
function dep_0084709C(P0: TObject): Integer;
begin Result := 0; end;
procedure dep_00597F8C(P0: TObject; P1: Integer);
begin end;
procedure TV005FF0AC.sub_005FF0AC(A: Integer; B: Integer; S0: TW005FF0AC_1; S1: Integer);
var L4: AnsiString; L0: TW005FF0AC_0;
begin
  if dep_00705DF4(dep_00705944) = 0 then Exit;
  dep_00405498(L4, S1);
  L0 := TW005FF0AC_0(dep_005999B0(dep_00705DF4(dep_00705944), L4));
  if L0 = nil then Exit;
  dep_00597F8C(L0, dep_0084709C(S0));
end;
end.
