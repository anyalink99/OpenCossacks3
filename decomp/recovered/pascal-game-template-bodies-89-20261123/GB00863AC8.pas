//@TS.sub_00863AC8
unit GB00863AC8;
interface
type
TP = class(TObject)
  F4: Pointer;
  Pad: array[8..$1B] of Byte;
  F1C: Integer;
end;
TS = class(TObject)
  F4: Pointer;
  F8: TP;
  FC: Integer;
  procedure sub_00863AC8(P: TP);
end;
implementation
procedure TS.sub_00863AC8(P: TP);
begin
  if (P <> nil) and ((P.F4 = F4) or (Pointer(Self) = P.F4)) then begin
    F8 := P;
    FC := P.F1C;
  end else if P = nil then begin
    F8 := nil;
    FC := -1;
  end;
end;
end.
