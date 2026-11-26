unit GB00579430;
interface
type
TE = class(TObject) constructor dep_00410DD4(const Msg: AnsiString); end;
TEC = class of TE;
var
  dep_0040AF14: TEC;
  dep_00577B54: Pointer;
function dep_004AFF5C(A, B: Integer): Integer; stdcall;
function dep_00407AE0(R: Pointer): AnsiString;
procedure sub_00579430;
implementation
constructor TE.dep_00410DD4(const Msg: AnsiString); begin end;
function dep_004AFF5C(A, B: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00407AE0(R: Pointer): AnsiString; begin end;
procedure sub_00579430;
begin
  if dep_004AFF5C(0, 0) = 0 then
    raise dep_0040AF14.dep_00410DD4(dep_00407AE0(@dep_00577B54));
end;
end.
