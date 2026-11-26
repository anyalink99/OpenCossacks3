//@sub_006DD638
//keepcls TC004C66AC
unit GB006DD638;
interface
type
TC004C66AC = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  class function v2C: Pointer; virtual;
end;
TCC = class of TC004C66AC;
function dep_004C4254(X: Pointer): TClass;
function sub_006DD638(X: Pointer): Pointer; stdcall;
implementation
procedure TC004C66AC.v0; begin end;
procedure TC004C66AC.v1; begin end;
procedure TC004C66AC.v2; begin end;
procedure TC004C66AC.v3; begin end;
procedure TC004C66AC.v4; begin end;
procedure TC004C66AC.v5; begin end;
procedure TC004C66AC.v6; begin end;
procedure TC004C66AC.v7; begin end;
procedure TC004C66AC.v8; begin end;
procedure TC004C66AC.v9; begin end;
procedure TC004C66AC.v10; begin end;
class function TC004C66AC.v2C: Pointer; begin Result := nil; end;
function dep_004C4254(X: Pointer): TClass; begin Result := nil; end;
function sub_006DD638(X: Pointer): Pointer; stdcall;
var P: TClass;
begin
  P := dep_004C4254(X);
  if (P <> nil) and P.InheritsFrom(TC004C66AC) then
    Result := TCC(P).v2C
  else
    Result := nil;
end;
end.
