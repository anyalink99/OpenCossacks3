unit GB00528FD8;
interface
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString;
procedure dep_00891280(const S: AnsiString; const T: AnsiString);
procedure sub_00528FD8(A, B: Integer; const C: AnsiString; D: Integer); stdcall;
implementation
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString; begin end;
procedure dep_00891280(const S: AnsiString; const T: AnsiString); begin end;
procedure sub_00528FD8(A, B: Integer; const C: AnsiString; D: Integer); stdcall;
begin
  dep_00891280(dep_0040DDF8('Out of range: Line: %d, Column: %d, Array: %s, Index: %d', [A, B, C, D]), 'Runtime-error');
end;
end.
