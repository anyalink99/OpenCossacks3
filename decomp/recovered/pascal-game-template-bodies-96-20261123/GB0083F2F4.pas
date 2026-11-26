unit GB0083F2F4;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(var Buf; Count: Integer): Integer; virtual;
end;
TE = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7(P: TS); virtual;
end;
TW = record S: Pointer end;
TX = class(TObject)
  procedure dep_008394B8(P: TS);
  procedure dep_0083F36C;
  function dep_0083F348: TE;
  procedure sub_0083F2F4(R: TW);
end;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
function TS.V3(var Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TE.V0; begin end;
procedure TE.V1; begin end;
procedure TE.V2; begin end;
procedure TE.V3; begin end;
procedure TE.V4; begin end;
procedure TE.V5; begin end;
procedure TE.V6; begin end;
procedure TE.V7(P: TS); begin end;
procedure TX.dep_008394B8(P: TS); begin end;
procedure TX.dep_0083F36C; begin end;
function TX.dep_0083F348: TE; begin Result := nil; end;
procedure TX.sub_0083F2F4(R: TW);
var N, I: Integer;
begin
  if R.S <> nil then begin
    dep_008394B8(TS(R.S));
    TS(R.S).V3(N, 4);
    dep_0083F36C;
    for I := 0 to N - 1 do
      dep_0083F348.V7(TS(R.S));
  end;
end;
end.
