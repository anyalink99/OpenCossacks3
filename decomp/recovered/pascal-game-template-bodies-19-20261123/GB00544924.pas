unit GB00544924;
interface
type
TW00544924_0 = class;
TV00544924 = class;
TW00544924_2 = class;
TW00544924_0 = class(TObject)
  procedure dep_005433F0;
  procedure dep_00543A24(P0: TObject);
end;
TV00544924 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW00544924_0;
  F24: TW00544924_2;
  procedure dep_005449B8;
  procedure sub_00544924;
end;
TW00544924_2 = class(TObject)
  function dep_004C3618: Boolean;
end;
implementation
procedure TW00544924_0.dep_005433F0;
begin end;
procedure TW00544924_0.dep_00543A24(P0: TObject);
begin end;
procedure TV00544924.dep_005449B8;
begin end;
function TW00544924_2.dep_004C3618: Boolean;
begin Result := False; end;
procedure TV00544924.sub_00544924;
begin
  F20.dep_005433F0;
  if F24.dep_004C3618 then begin
F20.dep_00543A24(F24);
end;
  dep_005449B8;
end;
end.
