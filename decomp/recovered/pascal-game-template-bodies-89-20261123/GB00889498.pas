//@TS.sub_00889498
unit GB00889498;
interface
type
TI = class(TObject)
  procedure dep_008890AC(P: Pointer);
end;
TL = class(TObject)
  F4: Pointer;
  F8: Integer;
  function dep_00424D50(I: Integer): TI;
end;
TS = class(TObject)
  Pad: array[0..$A0-5] of Byte;
  FA0: TL;
  procedure sub_00889498;
end;
implementation
procedure TI.dep_008890AC(P: Pointer); begin end;
function TL.dep_00424D50(I: Integer): TI; begin Result := nil; end;
procedure TS.sub_00889498;
begin
  while FA0.F8 > 0 do
    FA0.dep_00424D50(FA0.F8 - 1).dep_008890AC(nil);
end;
end.
