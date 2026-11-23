unit GB007ED7C0;
interface
type
TV007ED7C0 = class;
TV007ED7C0 = class(TObject)
  procedure dep_007ED7B0(P0: Integer);
  procedure sub_007ED7C0(A: Integer; B: Integer; S0: Single);
end;
function dep_004A6A5C(P0: Single): Integer; stdcall;
implementation
procedure TV007ED7C0.dep_007ED7B0(P0: Integer);
begin end;
function dep_004A6A5C(P0: Single): Integer; stdcall;
begin Result := 0; end;
procedure TV007ED7C0.sub_007ED7C0(A: Integer; B: Integer; S0: Single);
begin
  if S0 > 0.0 then begin
dep_007ED7B0(dep_004A6A5C((1000.0 / S0)));
end else begin
dep_007ED7B0(0);
end;
end;
end.
