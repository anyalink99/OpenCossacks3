unit GB007EF790;
interface
type
TV007EF790 = class;
TV007EF790 = class(TObject)
  procedure dep_007EF780(P0: Integer);
  procedure sub_007EF790(A: Integer; B: Integer; S0: Single);
end;
function dep_004A6A5C(P0: Single): Integer; stdcall;
implementation
procedure TV007EF790.dep_007EF780(P0: Integer);
begin end;
function dep_004A6A5C(P0: Single): Integer; stdcall;
begin Result := 0; end;
procedure TV007EF790.sub_007EF790(A: Integer; B: Integer; S0: Single);
begin
  if S0 > 0.0 then begin
dep_007EF780(dep_004A6A5C((1000.0 / S0)));
end else begin
dep_007EF780(0);
end;
end;
end.
