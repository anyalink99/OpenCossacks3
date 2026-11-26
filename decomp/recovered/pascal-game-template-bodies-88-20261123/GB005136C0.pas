unit GB005136C0;
interface
type
TS = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure Write(P: Pointer; N: Integer); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: array of Byte;
  procedure sub_005136C0(S: TS);
end;
implementation
procedure TS.V00; begin end;
procedure TS.V01; begin end;
procedure TS.V02; begin end;
procedure TS.V03; begin end;
procedure TS.Write(P: Pointer; N: Integer); begin end;
procedure TX.sub_005136C0(S: TS);
begin
  if Length(F10) > 0 then
    S.Write(F10, Length(F10));
end;
end.
