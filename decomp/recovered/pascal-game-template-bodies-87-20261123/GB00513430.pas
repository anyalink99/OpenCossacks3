unit GB00513430;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  function V4(const Buf; Count: Integer): Integer; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: array of Byte;
  procedure sub_00513430(P: TS);
end;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
function TS.V4(const Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TX.sub_00513430(P: TS);
begin
  if Length(F2C) > 0 then P.V4(Pointer(F2C)^, Length(F2C));
end;
end.