unit GB00565958;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00565958_0 = class;
TV00565958 = class;
TW00565958_2 = class;
TW00565958_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV00565958 = class(TObject)
  Pad0: array[0..339] of Byte;
  F158: TW00565958_0;
  procedure sub_00565958(A: Integer; B: Integer);
end;
TW00565958_2 = class(TObject)

end;
procedure dep_0056233C(P0: TObject; P1: Integer);
implementation
procedure dep_0056233C(P0: TObject; P1: Integer);
begin end;
procedure TV00565958.sub_00565958(A: Integer; B: Integer);
begin
  dep_0056233C(TW00565958_2(PA4(F158.F8)^[A]), B);
end;
end.
