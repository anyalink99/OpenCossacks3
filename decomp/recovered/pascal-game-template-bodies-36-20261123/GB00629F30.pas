unit GB00629F30;
interface
type
TV00629F30 = class;
TW00629F30_1 = class;
TV00629F30 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  procedure dep_004CC5B4(P0: TObject);
  procedure sub_00629F30(A: TW00629F30_1);
end;
TW00629F30_1 = class(TObject)
  procedure dep_0042A020;
  function dep_00429E48: Single;
end;
implementation
procedure TV00629F30.dep_004CC5B4(P0: TObject);
begin end;
procedure TW00629F30_1.dep_0042A020;
begin end;
function TW00629F30_1.dep_00429E48: Single;
begin Result := 0; end;
procedure TV00629F30.sub_00629F30(A: TW00629F30_1);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  FC := A.dep_00429E48;
end;
end.
