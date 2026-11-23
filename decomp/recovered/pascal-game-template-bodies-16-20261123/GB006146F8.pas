unit GB006146F8;
interface
type
TW006146F8_0 = class;
TW006146F8_1 = class;
TV006146F8 = class;
TW006146F8_3 = class;
TW006146F8_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
end;
TW006146F8_1 = class(TObject)
  procedure dep_00614430(P0: Integer);
end;
TV006146F8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: TW006146F8_1;
  F18: TW006146F8_3;
  procedure sub_006146F8(A: TW006146F8_0);
end;
TW006146F8_3 = class(TObject)
  procedure dep_00614430(P0: Integer);
end;
implementation
procedure TW006146F8_1.dep_00614430(P0: Integer);
begin end;
procedure TW006146F8_3.dep_00614430(P0: Integer);
begin end;
procedure TV006146F8.sub_006146F8(A: TW006146F8_0);
begin
  if Pointer(A) = nil then Exit;
  F14.dep_00614430(A.F14);
  F18.dep_00614430(A.F18);
  F8 := A.F8;
  FC := A.FC;
  F10 := A.F10;
end;
end.
