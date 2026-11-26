unit GB00418444;
interface
function dep_0041843C(A: Pointer; B: Pointer; C: Word; D: Word): Integer; stdcall;
function sub_00418444(A: Pointer; B: Pointer; C: Integer; D: Word; E: Word): Integer; stdcall;
implementation
function dep_0041843C(A: Pointer; B: Pointer; C: Word; D: Word): Integer; stdcall; begin Result := 0; end;
function sub_00418444(A: Pointer; B: Pointer; C: Integer; D: Word; E: Word): Integer; stdcall;
begin
  if C <> $400 then Result := Integer($80004001) else Result := dep_0041843C(A, B, D, E);
end;
end.