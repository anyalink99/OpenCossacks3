unit GB005134F0;
interface
type
TS = class(TObject)
  function GetSize: Integer; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure Read(P: Pointer; N: Integer); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: array of Byte;
  procedure sub_005134F0(S: TS);
end;
implementation
function TS.GetSize: Integer; begin Result := 0; end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.Read(P: Pointer; N: Integer); begin end;
procedure TX.sub_005134F0(S: TS);
begin
  SetLength(F10, S.GetSize);
  if Length(F10) > 0 then
    S.Read(F10, Length(F10));
end;
end.
