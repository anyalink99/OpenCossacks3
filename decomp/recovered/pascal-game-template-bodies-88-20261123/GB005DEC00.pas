unit GB005DEC00;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buf; Count: Longint): Longint; virtual;
end;
TX = class(TObject)
  procedure dep_005DE980;
  procedure dep_005DEB28(const W: WideString);
  procedure sub_005DEC00(P: TS);
end;
function dep_00846AFC(P: TS): WideString;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
function TS.Read(var Buf; Count: Longint): Longint; begin Result := 0; end;
procedure TX.dep_005DE980; begin end;
procedure TX.dep_005DEB28(const W: WideString); begin end;
function dep_00846AFC(P: TS): WideString; begin end;
procedure TX.sub_005DEC00(P: TS);
var
  N, I: Integer;
  W: WideString;
begin
  dep_005DE980;
  P.Read(N, 4);
  for I := 0 to N - 1 do begin
    W := dep_00846AFC(P);
    dep_005DEB28(W);
  end;
end;
end.
