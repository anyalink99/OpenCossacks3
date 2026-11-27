//SYM sub_00473718
unit GB00473718;
interface
function dep_0042F464(A: Int64): Longint; stdcall;
function sub_00473718(A: Int64): Longint; stdcall;
implementation
function dep_0042F464(A: Int64): Longint; stdcall; begin Result := 0; end;
function sub_00473718(A: Int64): Longint; stdcall;
begin
  Result := dep_0042F464(A);
  if False then dep_0042F464(Longint(@Result));
end;
end.
