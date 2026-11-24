unit GB007C39A0;
interface
type
TV007C39A0 = class;
TW007C39A0_1 = class;
TV007C39A0 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TW007C39A0_1;
  function dep_004C9D90: Integer;
  function dep_004C9D70(P0: Integer): TW007C39A0_1;
  procedure sub_007C39A0;
end;
TW007C39A0_1 = class(TObject)

end;
implementation
function TV007C39A0.dep_004C9D90: Integer;
begin Result := 0; end;
function TV007C39A0.dep_004C9D70(P0: Integer): TW007C39A0_1;
begin Result := nil; end;
procedure TV007C39A0.sub_007C39A0;
var L0: Integer; I1: Integer;
begin
  L0 := dep_004C9D90;
  for I1 := (L0 - 1) downto 0 do begin
if FA4 <> dep_004C9D70(I1) then begin
dep_004C9D70(I1).Destroy;
end;
end;
end;
end.
