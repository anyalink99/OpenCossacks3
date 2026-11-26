unit GB0089B520;
interface
function sub_0089B520(S: AnsiString; Start: Integer): Integer;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_004032A8: Integer;
function dep_00403310(I: Integer): AnsiString;
implementation
function dep_004032A8: Integer; begin Result := 0; end;
function dep_00403310(I: Integer): AnsiString; begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_0089B520(S: AnsiString; Start: Integer): Integer;
var I: Integer; P: AnsiString;
begin
  if dep_004032A8 > Start - 1 then begin
    Result := -1;
    for I := Start to dep_004032A8 do begin
      P := dep_00403310(I);
      if (P[1] = '-') or (P[1] = '+') then begin
        Delete(P, 1, 1);
        if dep_0040BE30(P, S) then begin
          Result := I;
          Exit;
        end;
      end;
    end;
  end else Result := -1;
end;
end.
