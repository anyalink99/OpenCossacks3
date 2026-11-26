unit GB005A27D0;
interface
function dep_00408A54(P: Pointer): LongBool; stdcall;
function sub_005A27D0(P: Pointer): Boolean;
implementation
function dep_00408A54(P: Pointer): LongBool; stdcall; begin Result := False; end;
function sub_005A27D0(P: Pointer): Boolean;
begin
  Result := dep_00408A54(P);
end;
end.
