unit GB0057E258;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(const Buf; Count: Integer): Integer; virtual;
end;
TB = class(TObject)
  procedure dep_0057DA30(S: TS);
end;
TX = class(TObject)
  Pad0: array[0..$268-5] of Byte;
  F268: TB;
  F26C: TB;
  F270: TB;
  F274: TB;
  F278: TB;
  Pad1: array[0..$284-$27C-1] of Byte;
  F284: Byte;
  Pad2: array[0..$2A4-$285-1] of Byte;
  F2A4: Byte;
  F2A5: Byte;
  procedure dep_0086C174(S: TS);
  procedure sub_0057E258(S: TS);
end;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
function TS.V3(const Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TB.dep_0057DA30(S: TS); begin end;
procedure TX.dep_0086C174(S: TS); begin end;
procedure TX.sub_0057E258(S: TS);
begin
  if S = nil then Exit;
  dep_0086C174(S);
  if F268 <> nil then F268.dep_0057DA30(S);
  if F26C <> nil then F26C.dep_0057DA30(S);
  if F270 <> nil then F270.dep_0057DA30(S);
  if F274 <> nil then F274.dep_0057DA30(S);
  if F278 <> nil then F278.dep_0057DA30(S);
  S.V3(F284, 1);
  S.V3(F2A4, 1);
  S.V3(F2A5, 1);
end;
end.
