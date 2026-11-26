unit GB008ECF98;
interface
type
TX = class(TObject)
  procedure dep_008971C4(const A, B: AnsiString);
end;
TP = class(TObject)
  Pad0: array[0..$370-5] of Byte;
  F370: Boolean;
  procedure Outer;
end;
function dep_0089B520(const S: AnsiString; I: Integer): Integer;
function dep_0089B5E4(I, N: Integer): AnsiString;
implementation
procedure TX.dep_008971C4(const A, B: AnsiString); begin end;
function dep_0089B520(const S: AnsiString; I: Integer): Integer; begin Result := 0; end;
function dep_0089B5E4(I, N: Integer): AnsiString; begin Result := ''; end;
procedure TP.Outer;
  procedure sub_008ECF98(S: AnsiString; X: TX);
  var I: Integer; A, B: AnsiString;
  begin
    I := 0;
    repeat
      I := dep_0089B520(S, I + 1);
      if I > 0 then
      begin
        A := dep_0089B5E4(I, 1);
        B := dep_0089B5E4(I, 2);
        X.dep_008971C4(A, B);
        F370 := True;
      end;
    until I = -1;
  end;
begin
  sub_008ECF98('', nil);
end;
end.
