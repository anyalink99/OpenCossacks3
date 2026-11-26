unit GB005B4CC4;
//SYM sub_005B4CC4
interface
type
TRS = record X: Single; end;
function dep_005A2F90(X: Single): PChar;
procedure sub_005B4CC4(R: TRS; var S: AnsiString);
implementation
function dep_005A2F90(X: Single): PChar; begin Result := nil; end;
procedure sub_005B4CC4(R: TRS; var S: AnsiString);
begin
  S := dep_005A2F90(R.X);
end;
end.
