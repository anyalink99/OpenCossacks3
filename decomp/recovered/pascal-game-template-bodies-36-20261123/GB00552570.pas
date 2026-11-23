unit GB00552570;
interface
type
TW00552570_0 = class;
TV00552570 = class;
TW00552570_2 = class;
TW00552570_0 = class(TObject)
  function dep_004C3618: Boolean;
end;
TV00552570 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: TW00552570_2;
  procedure dep_00509468(P0: TObject; P1: Integer);
  procedure sub_00552570(A: TW00552570_0; B: Integer);
end;
TW00552570_2 = class(TObject)
  procedure dep_00425D38;
end;
implementation
function TW00552570_0.dep_004C3618: Boolean;
begin Result := False; end;
procedure TV00552570.dep_00509468(P0: TObject; P1: Integer);
begin end;
procedure TW00552570_2.dep_00425D38;
begin end;
procedure TV00552570.sub_00552570(A: TW00552570_0; B: Integer);
begin
  if not A.dep_004C3618 then Exit;
  if F120 <> nil then begin
F120.dep_00425D38;
end;
  dep_00509468(A, B);
end;
end.
