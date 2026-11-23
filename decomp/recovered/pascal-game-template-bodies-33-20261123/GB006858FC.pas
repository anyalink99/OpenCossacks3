unit GB006858FC;
interface
type
TW006858FC_0 = class;
TW006858FC_1 = class;
TW006858FC_2 = class;
TW006858FC_3 = class;
TW006858FC_0 = class(TObject)
  Pad0: array[0..699] of Byte;
  F2C0: Integer;
end;
TW006858FC_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006858FC_2;
end;
TW006858FC_2 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW006858FC_3;
  function dep_00710248: TW006858FC_0;
end;
TW006858FC_3 = class(TObject)
  procedure dep_00733828(P0: Integer);
end;
TV006858FC = class(TObject) procedure sub_006858FC; end;
function dep_00705944: TW006858FC_1;
implementation
function TW006858FC_2.dep_00710248: TW006858FC_0;
begin Result := nil; end;
procedure TW006858FC_3.dep_00733828(P0: Integer);
begin end;
function dep_00705944: TW006858FC_1;
begin Result := nil; end;
procedure TV006858FC.sub_006858FC;
begin
  dep_00705944.F4C.F6C.dep_00733828(dep_00705944.F4C.dep_00710248.F2C0);
end;
end.
