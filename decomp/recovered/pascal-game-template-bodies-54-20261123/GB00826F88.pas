unit GB00826F88;
interface
type TMP00826F88_28 = procedure(P0: Integer; P1: TObject) of object;
type
TW00826F88_0 = class;
TW00826F88_1 = class;
TW00826F88_0 = class(TObject)
  F4: TW00826F88_1;
  Pad0: array[0..31] of Byte;
  F28: TMP00826F88_28;
end;
TW00826F88_1 = class(TObject)
  procedure dep_0089E0F0(P0: Integer);
end;
TV00826F88 = class(TObject) procedure sub_00826F88(A: Integer; B: TW00826F88_0); end;
implementation
procedure TW00826F88_1.dep_0089E0F0(P0: Integer);
begin end;
procedure TV00826F88.sub_00826F88(A: Integer; B: TW00826F88_0);
begin
  B.F28(A, B);
  B.F4.dep_0089E0F0(0);
end;
end.
