unit GB004EA12C;
interface
type
TS = set of 0..7;
TY = class(TObject)
  Pad0: array[0..$22-5] of Byte;
  F22: TS;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(Sender: TObject); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TY;
  procedure M;
end;
implementation
procedure TY.V0; begin end;
procedure TY.V1; begin end;
procedure TY.V2; begin end;
procedure TY.V3; begin end;
procedure TY.V4(Sender: TObject); begin end;
procedure TX.M;
begin
  Include(F18.F22, 0);
  F18.V4(Self);
end;
end.
