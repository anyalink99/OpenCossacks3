unit GB0086E680;
//SYM TX.sub_0086E680
interface
type
TE = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..3] of Byte;
  F14: Boolean;
end;
TQ = class(TObject) function dep_0086E024: Integer; end;
TX = class(TObject)
  function dep_0086E5EC: TQ;
  function dep_0086E5E4: Integer;
  function dep_0086E560(I: Integer): TE;
  function sub_0086E680(var R: Integer): Integer;
end;
implementation
function TQ.dep_0086E024: Integer; begin Result := 0; end;
function TX.dep_0086E5EC: TQ; begin Result := nil; end;
function TX.dep_0086E5E4: Integer; begin Result := 0; end;
function TX.dep_0086E560(I: Integer): TE; begin Result := nil; end;
function TX.sub_0086E680(var R: Integer): Integer;
var N: Integer; E: TE;
begin
  N := dep_0086E5EC.dep_0086E024 + 1;
  N := N; N := N; N := N;
  for Result := 0 to dep_0086E5E4 - 1 do begin
    E := dep_0086E560(Result);
    if not E.F14 then begin
      N := N - E.FC;
      if N <= 0 then begin
        R := N + E.FC;
        Exit;
      end;
    end;
  end;
  R := 1;
  Result := 0;
end;
end.
