unit GB00604EF8;
interface
type
TV00604EF8 = class;
TW00604EF8_1 = class;
TW00604EF8_2 = class;
TW00604EF8_3 = class;
TW00604EF8_4 = class;
TV00604EF8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00604EF8_1;
  F10: Boolean;
  Pad1: array[0..2] of Byte;
  F14: TW00604EF8_3;
  procedure sub_00604EF8;
end;
TW00604EF8_1 = class(TObject)
  Pad0: array[0..219] of Byte;
  FE0: TW00604EF8_2;
  procedure dep_00877D88(var P0);
end;
TW00604EF8_2 = class(TObject)
  procedure dep_00425D38;
end;
TW00604EF8_3 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00604B34(P0: Integer): TW00604EF8_4;
end;
TW00604EF8_4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
implementation
procedure TW00604EF8_1.dep_00877D88(var P0);
begin end;
procedure TW00604EF8_2.dep_00425D38;
begin end;
function TW00604EF8_3.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00604EF8_3.dep_00604B34(P0: Integer): TW00604EF8_4;
begin Result := nil; end;
procedure TV00604EF8.sub_00604EF8;
var L0: Integer; I1: Integer;
begin
  if not F10 then Exit;
  FC.FE0.dep_00425D38;
  L0 := F14.dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
FC.dep_00877D88(F14.dep_00604B34(I1).FC);
end;
end;
end.
