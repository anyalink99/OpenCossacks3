unit GB008494A4;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  function Read(var Buf; Count: Longint): Longint; virtual;
end;
TRS = record S: Pointer end;
TY = class(TObject)
  procedure dep_00848FEC(S: TS);
end;
TX = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: Integer;
  procedure dep_00425D38;
  function dep_0084935C: TY;
  procedure sub_008494A4(R: TRS);
end;
implementation
procedure TS.V0; begin end;
procedure TS.V4; begin end;
procedure TS.V8; begin end;
function TS.Read(var Buf; Count: Longint): Longint; begin Result := 0; end;
procedure TY.dep_00848FEC(S: TS); begin end;
procedure TX.dep_00425D38; begin end;
function TX.dep_0084935C: TY; begin Result := nil; end;
procedure TX.sub_008494A4(R: TRS);
var N: Integer; I: Integer;
begin
  if R.S <> nil then begin
    TS(R.S).Read(F18, 4);
    dep_00425D38;
    TS(R.S).Read(N, 4);
    for I := 0 to N - 1 do
      dep_0084935C.dep_00848FEC(TS(R.S));
  end;
end;
end.
