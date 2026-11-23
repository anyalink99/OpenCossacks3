unit GB006F8DA0;
interface
type
TW006F8DA0_0 = class;
TW006F8DA0_0 = class(TObject)

end;
var dep_0090512C: TW006F8DA0_0;
function dep_006F415C: Boolean;
function dep_00704738(P0: TObject; P1: Integer): Integer;
function sub_006F8DA0(S0: Integer): Integer; stdcall;
implementation
function dep_006F415C: Boolean;
begin Result := False; end;
function dep_00704738(P0: TObject; P1: Integer): Integer;
begin Result := 0; end;
function sub_006F8DA0(S0: Integer): Integer; stdcall;
begin
  if (dep_006F415C) and (Pointer(dep_0090512C) <> nil) then begin
Result := dep_00704738(dep_0090512C, S0);
end else begin
Result := 0;
end;
end;
end.
