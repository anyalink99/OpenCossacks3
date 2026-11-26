unit GB00843D8C;
interface
type
TS = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract;
  function Read(var Buf; Count: Integer): Integer; virtual; abstract;
end;
TRS = record S: TS; end;
TV = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract;
  procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v1C(R: TRS); virtual; abstract;
end;
TX = class(TObject)
  procedure dep_008394B8(R: TRS);
  procedure dep_00843E28;
  function dep_00843DE0: TV;
  procedure sub_00843D8C(R: TRS);
end;
implementation
procedure TX.dep_008394B8(R: TRS); begin end;
procedure TX.dep_00843E28; begin end;
function TX.dep_00843DE0: TV; begin Result := nil; end;
procedure TX.sub_00843D8C(R: TRS);
var N, I: Integer;
begin
  if R.S = nil then Exit;
  dep_008394B8(R);
  dep_00843E28;
  R.S.Read(N, 4);
  for I := 0 to N - 1 do
    dep_00843DE0.v1C(R);
end;
end.
