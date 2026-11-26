unit GB004076F0;
//va=4076F0
//size=19
//sym=sub_004076F0
//keep=@sub_004076F0
interface
type
TP = class(TObject)
  F4: Integer;
end;
function dep_00401430(P: Pointer): Integer; stdcall;
function sub_004076F0(P: TP): Integer; stdcall;
implementation
function dep_00401430(P: Pointer): Integer; stdcall; begin Result := 0; end;
function sub_004076F0(P: TP): Integer; stdcall;
begin
  Result := dep_00401430(@P.F4);
end;
end.
