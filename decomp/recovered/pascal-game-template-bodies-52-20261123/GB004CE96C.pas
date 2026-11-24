unit GB004CE96C;
interface
type
TV004CE96C = class;
TV004CE96C = class(TObject)
  procedure dep_004CE8BC(P0: Single);
  procedure sub_004CE96C(A: Integer; B: Integer; S0: Single; S1: Single);
end;
function dep_004A64B8(P0: Extended): Single; stdcall;
function dep_004A6914(P0: Extended): Single; stdcall;
implementation
procedure TV004CE96C.dep_004CE8BC(P0: Single);
begin end;
function dep_004A64B8(P0: Extended): Single; stdcall;
begin Result := 0; end;
function dep_004A6914(P0: Extended): Single; stdcall;
begin Result := 0; end;
procedure TV004CE96C.sub_004CE96C(A: Integer; B: Integer; S0: Single; S1: Single);
begin
  dep_004CE8BC((S1 / (dep_004A6914(dep_004A64B8((S0 / 2.0))) * 2.0)));
end;
end.
