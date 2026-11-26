unit GB00577E14;
interface
function dep_00408624(H: Integer): Integer; stdcall;
function dep_004AFBCC(N: Integer): PChar; stdcall;
procedure dep_004B03D0;
procedure dep_004BAAB8;
procedure dep_004BA4A4;
procedure dep_004BD754;
procedure sub_00577E14(H: Integer);
var dep_00903864: Integer;
  dep_00903868: AnsiString;
implementation
function dep_00408624(H: Integer): Integer; stdcall; begin end;
function dep_004AFBCC(N: Integer): PChar; stdcall; begin end;
procedure dep_004B03D0; begin end;
procedure dep_004BAAB8; begin end;
procedure dep_004BA4A4; begin end;
procedure dep_004BD754; begin end;
procedure sub_00577E14(H: Integer);
var T: Integer; S: AnsiString;
begin
  T := dep_00408624(H);
  if T <> dep_00903864 then
  begin
    S := dep_004AFBCC($1F00);
    if S <> dep_00903868 then
    begin
      dep_004B03D0;
      dep_004BAAB8;
      dep_00903868 := dep_004AFBCC($1F00);
    end
    else
    begin
      dep_004BA4A4;
      dep_004BD754;
    end;
    dep_00903864 := T;
  end;
end;
end.
