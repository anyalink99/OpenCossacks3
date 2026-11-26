unit GB007C2238;
interface
type
TC = class(TObject)
  function dep_007B1F4C: Integer;
end;
TX = class(TObject)
  Pad: array[4..$17] of Byte;
  F18: Integer;
  F1C: Byte;
  F1D: Byte;
  F1E: Word;
  F20: TC;
  function sub_007C2238(N: Integer): Integer;
end;
procedure dep_008CE250(A, B: Integer);
implementation
function TC.dep_007B1F4C: Integer; begin Result := 0; end;
procedure dep_008CE250(A, B: Integer); begin end;
function TX.sub_007C2238(N: Integer): Integer;
var T: Integer;
begin
  Result := 1;
  if N <> 0 then
  case F1D of
    0, 2: begin
      Result := F20.dep_007B1F4C div N;
      if F20.dep_007B1F4C mod N > 0 then Inc(Result);
    end;
    1: begin
      if N mod 2 = 0 then begin
        Result := (N + 2) div 2;
        T := Result * Result - 1;
      end else begin
        Result := (N + 1) div 2;
        T := Result * Result;
      end;
      T := F20.dep_007B1F4C - T;
      Result := Result + T div N;
      if T mod N > 0 then Inc(Result);
    end;
    3: begin
      Result := (F20.dep_007B1F4C * 2) div N;
      if (F20.dep_007B1F4C * 2) mod N > 0 then Inc(Result);
    end;
    4: Result := F18;
  else
    dep_008CE250(0, 0);
  end;
end;
end.
