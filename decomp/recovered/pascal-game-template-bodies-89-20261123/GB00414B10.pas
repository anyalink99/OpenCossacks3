unit GB00414B10;
interface
function dep_00408214: Integer;
procedure dep_0040881C(P: PChar; N: Integer); stdcall;
procedure sub_00414B10;
var dep_008FFAFC: Integer;
  dep_008FF9FC: array[Char] of Char;
implementation
function dep_00408214: Integer; begin Result := 0; end;
procedure dep_0040881C(P: PChar; N: Integer); stdcall; begin end;
procedure sub_00414B10;
var C: Char;
begin
  dep_008FFAFC := dep_00408214;
  for C := Low(Char) to High(Char) do dep_008FF9FC[C] := C;
  dep_0040881C(@dep_008FF9FC, 256);
end;
end.
