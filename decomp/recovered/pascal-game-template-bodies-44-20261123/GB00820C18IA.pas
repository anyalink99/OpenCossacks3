unit GB00820C18IA;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00820C18_0 = class;
TV00820C18 = class;
TW00820C18_2 = class;
TW00820C18_3 = class;
TW00820C18_0 = class(TObject)

end;
TV00820C18 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  procedure sub_00820C18(A: Integer; B: Byte; S0: Byte; S1: Integer);
end;
TW00820C18_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00820C18_3;
  Pad1: array[0..23] of Byte;
  F28: Byte;
end;
TW00820C18_3 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
end;
TC007C3160 = class(TW00820C18_3) end;
procedure dep_0089DD90(P0: TObject; P1: Integer);
implementation
procedure dep_0089DD90(P0: TObject; P1: Integer);
begin end;
procedure TV00820C18.sub_00820C18(A: Integer; B: Byte; S0: Byte; S1: Integer);
var I1: Integer;
begin
  for I1 := 0 to ((FC) - 1) do begin
if ((B) = 0) or (TW00820C18_2(PA4(F8)^[I1]).F28 <> 0) then begin
if (S0 = 0) or ((TW00820C18_2(PA4(F8)^[I1]).FC is TC007C3160)) then begin
if (S0 = 0) or (S1 = 0) or (TW00820C18_2(PA4(F8)^[I1]).FC.FA8 = S1) then begin
dep_0089DD90((TW00820C18_0(A)), PA4(F8)^[I1]);
end;
end;
end;
end;
end;
end.
