unit GB00869EA0;
interface
type
TS = set of 0..7;
TEv = procedure(Sender: TObject; P: Integer; B: TS) of object;
TX = class(TObject)
  Pad: array[0..$140-5] of Byte;
  FOn: TEv;
  procedure sub_00869EA0(P: Integer; B: TS);
end;
implementation
procedure TX.sub_00869EA0(P: Integer; B: TS);
begin
  if Assigned(FOn) then FOn(Self, P * 1, B);
end;
end.
