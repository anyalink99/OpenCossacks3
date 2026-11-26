unit GB00835078;
interface
type
TS = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract;
  function Read(var Buf; Count: Integer): Integer; virtual; abstract;
end;
TI = class(TObject)
  procedure dep_00834C64(S: TS);
end;
TX = class(TObject)
  procedure dep_00425D38;
  function dep_00834F70(A: Integer): TI;
  procedure sub_00835078(S: TS);
end;
implementation
procedure TI.dep_00834C64(S: TS); begin end;
procedure TX.dep_00425D38; begin end;
function TX.dep_00834F70(A: Integer): TI; begin Result := nil; end;
procedure TX.sub_00835078(S: TS);
var N: Integer;
begin
  if S = nil then Exit;
  dep_00425D38;
  S.Read(N, 4);
  for N := N - 1 downto 0 do
    dep_00834F70(0).dep_00834C64(S);
end;
end.
