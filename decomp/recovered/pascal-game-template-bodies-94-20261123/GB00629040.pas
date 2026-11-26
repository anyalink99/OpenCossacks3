unit GB00629040;
interface
type
TF = class(TObject) Pad: array[0..$A8-5] of Byte; FA8: AnsiString; end;
TO2 = class(TObject) F4: TF; end;
TX = class(TObject)
  procedure dep_00629D24;
  procedure dep_00629D7C;
  function dep_00629F00: Integer;
  function dep_00629E8C(I: Integer): TO2;
  procedure sub_00629040(const N: AnsiString; var R: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_0089B208(const N: AnsiString; var A, B: AnsiString): Integer;
implementation
procedure TX.dep_00629D24; begin end;
procedure TX.dep_00629D7C; begin end;
function TX.dep_00629F00: Integer; begin Result := 0; end;
function TX.dep_00629E8C(I: Integer): TO2; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const N: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
procedure TX.sub_00629040(const N: AnsiString; var R: AnsiString);
var A, B: AnsiString; I: Integer; O: TO2;
begin
  R := '';
  if dep_0040BE30(N, 'Clear') then
    dep_00629D24
  else if dep_0040BE30(N, 'Clean') then
    dep_00629D7C
  else begin
    I := dep_0089B208(N, A, B);
    if (I >= 0) and (I < dep_00629F00) then begin
      O := dep_00629E8C(I);
      if ((O <> nil) or (O.F4 <> nil)) and (dep_0040BE30(A, 'Get') or dep_0040BE30(A, 'Name')) then
        R := O.F4.FA8;
    end;
  end;
end;
end.
