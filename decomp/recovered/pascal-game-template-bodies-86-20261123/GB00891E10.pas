unit GB00891E10;
interface
function dep_00891CF0(const S: string; var A, B, C, D: Integer): Boolean;
function dep_0040DDF8(const Fmt: string; const Args: array of const): string;
function sub_00891E10(S: string; var R: string): Boolean;
implementation
function dep_00891CF0(const S: string; var A, B, C, D: Integer): Boolean; begin Result := False; end;
function dep_0040DDF8(const Fmt: string; const Args: array of const): string; begin end;
function sub_00891E10(S: string; var R: string): Boolean;
var A, B, C, D: Integer;
begin
  Result := dep_00891CF0(S, A, B, C, D);
  if Result then
    R := dep_0040DDF8('%d.%d.%d.%d', [A, B, C, D]);
end;
end.
