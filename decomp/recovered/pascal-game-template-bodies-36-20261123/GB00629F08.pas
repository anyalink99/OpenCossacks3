unit GB00629F08;
interface
type
TV00629F08 = class;
TW00629F08_1 = class;
TV00629F08 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  procedure dep_004CC59C(P0: TObject);
  procedure sub_00629F08(A: TW00629F08_1);
end;
TW00629F08_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042C108(P0: Single);
end;
implementation
procedure TV00629F08.dep_004CC59C(P0: TObject);
begin end;
procedure TW00629F08_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00629F08_1.dep_0042C108(P0: Single);
begin end;
procedure TV00629F08.sub_00629F08(A: TW00629F08_1);
begin
  dep_004CC59C(A);
  A.dep_0042C238(0);
  A.dep_0042C108(FC);
end;
end.
