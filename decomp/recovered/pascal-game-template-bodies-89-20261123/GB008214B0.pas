//@TS.sub_008214B0
unit GB008214B0;
interface
type
TRec = record A, B: Integer; end;
TI = class(TObject)
  procedure dep_0081F7F0(const X: TRec);
end;
PIArr = ^TIArr;
TIArr = array[0..$FFFFF] of TI;
TS = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
  procedure sub_008214B0(const X: TRec);
end;
implementation
procedure TI.dep_0081F7F0(const X: TRec); begin end;
procedure TS.sub_008214B0(const X: TRec);
var I: Integer;
begin
  for I := FC - 1 downto 0 do F8^[I].dep_0081F7F0(X);
end;
end.
