unit GB00407704;
interface
type
TP = class(TObject)
  F4: Integer;
end;
function dep_00401438(P: Pointer): Integer; stdcall;
function sub_00407704(P: TP): Integer; stdcall;
implementation
function dep_00401438(P: Pointer): Integer; stdcall; begin Result := 0; end;
function sub_00407704(P: TP): Integer; stdcall;
begin
  P := P;
  Result := dep_00401438(@P.F4);
  if Result = 0 then P.Destroy;
end;
end.
