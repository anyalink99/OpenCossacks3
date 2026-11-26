unit GB00628DF4;
interface
type
TV = record X, Y, Z: Single; end;
TQ = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TV;
end;
TX = class(TObject)
  function dep_00629F00: Integer;
  function dep_00629E8C(N: Integer): TQ;
  procedure sub_00628DF4(const S: AnsiString; X, Y, Z: Single);
end;
function dep_0089B208(const P: AnsiString; var A, B: AnsiString): Integer;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_004A2144(X, Y, Z: Single): TV;
implementation
function dep_0089B208(const P: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TV; begin end;
function TX.dep_00629F00: Integer; begin Result := 0; end;
function TX.dep_00629E8C(N: Integer): TQ; begin Result := nil; end;
procedure TX.sub_00628DF4(const S: AnsiString; X, Y, Z: Single);
var A, B: AnsiString; N: Integer; Q: TQ;
begin
  N := dep_0089B208(S, A, B);
  if (N >= 0) and (N < dep_00629F00) then begin
    Q := dep_00629E8C(N);
    if (Q <> nil) and dep_0040BE30(A, 'Position') then
      Q.F8 := dep_004A2144(X, Y, Z);
  end;
end;
end.
