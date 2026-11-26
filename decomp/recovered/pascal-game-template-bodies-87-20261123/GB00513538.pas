unit GB00513538;
interface
type
TS = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  function Write(const Buffer; Count: Longint): Longint; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: array of Byte;
  procedure M(S: TS);
end;
implementation
procedure TS.V0; begin end; procedure TS.V1; begin end; procedure TS.V2; begin end; procedure TS.V3; begin end;
function TS.Write(const Buffer; Count: Longint): Longint; begin Result := 0; end;
procedure TX.M(S: TS);
begin
  if Length(F10) > 0 then S.Write(Pointer(F10)^, Length(F10));
end;
end.
