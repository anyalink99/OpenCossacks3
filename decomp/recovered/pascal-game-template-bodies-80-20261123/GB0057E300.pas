unit GB0057E300;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  function V4(const Buf; Count: Integer): Integer; virtual;
end;
TC = class(TObject)
  procedure dep_0057DAE4(S: TS);
end;
TX = class(TObject)
  Pad0: array[0..$268-4-1] of Byte;
  F268: TC;
  F26C: TC;
  F270: TC;
  F274: TC;
  F278: TC;
  Pad1: array[0..$284-$27C-1] of Byte;
  F284: Byte;
  Pad2: array[0..$2A4-$285-1] of Byte;
  F2A4: Byte;
  F2A5: Byte;
  procedure dep_0086C514(S: TS);
  procedure sub_0057E300(S: TS);
end;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
function TS.V4(const Buf; Count: Integer): Integer; begin end;
procedure TC.dep_0057DAE4(S: TS); begin end;
procedure TX.dep_0086C514(S: TS); begin end;
procedure TX.sub_0057E300(S: TS);
begin
  if S <> nil then
  begin
    dep_0086C514(S);
    if F268 <> nil then F268.dep_0057DAE4(S);
    if F26C <> nil then F26C.dep_0057DAE4(S);
    if F270 <> nil then F270.dep_0057DAE4(S);
    if F274 <> nil then F274.dep_0057DAE4(S);
    if F278 <> nil then F278.dep_0057DAE4(S);
    S.V4(F284, 1);
    S.V4(F2A4, 1);
    S.V4(F2A5, 1);
  end;
end;
end.
