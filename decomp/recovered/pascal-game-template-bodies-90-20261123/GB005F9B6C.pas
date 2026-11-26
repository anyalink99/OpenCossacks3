unit GB005F9B6C;
interface
function dep_00408C6C(W: Integer; T, C: PChar; F: Integer): Integer; stdcall;
procedure sub_005F9B6C(P: PChar);
implementation
function dep_00408C6C(W: Integer; T, C: PChar; F: Integer): Integer; stdcall; begin Result := 0; end;
procedure sub_005F9B6C(P: PChar);
begin
  dep_00408C6C(0, P, 'SendKeys', 0);
end;
end.
