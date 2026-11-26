unit GB00629164;
interface
type
TK = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8, FC, F10: Single;
end;
TX = class(TObject)
  function dep_00629F00: Integer;
  function dep_00629E8C(I: Integer): TK;
  procedure sub_00629164(const Name: AnsiString; var X, Y, Z: Single);
end;
function dep_0089B208(const N: AnsiString; var S, T: AnsiString): Integer;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0089B208(const N: AnsiString; var S, T: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.dep_00629F00: Integer; begin Result := 0; end;
function TX.dep_00629E8C(I: Integer): TK; begin Result := nil; end;
procedure TX.sub_00629164(const Name: AnsiString; var X, Y, Z: Single);
var S, T: AnsiString; I: Integer; O: TK;
begin
  I := dep_0089B208(Name, S, T);
  if (I >= 0) and (I < dep_00629F00) then begin
    O := dep_00629E8C(I);
    if (O <> nil) and (dep_0040BE30(S, 'Get') or dep_0040BE30(S, 'Position')) then begin
      X := O.F8;
      Y := O.FC;
      Z := O.F10;
    end;
  end;
end;
end.
