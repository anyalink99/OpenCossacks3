unit GB007611BC;
interface
type
TW007611BC_0 = class;
TW007611BC_1 = class;
TW007611BC_2 = class;
TV007611BC = class;
TW007611BC_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
end;
TW007611BC_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW007611BC_2;
end;
TW007611BC_2 = class(TObject)
  function dep_00760444: TW007611BC_0;
end;
TV007611BC = class(TObject)
  F4: TW007611BC_1;
  Pad0: array[0..11] of Byte;
  F14: AnsiString;
  procedure sub_007611BC;
end;
implementation
function TW007611BC_2.dep_00760444: TW007611BC_0;
begin Result := nil; end;
procedure TV007611BC.sub_007611BC;
var L0: TW007611BC_0;
begin
  L0 := F4.F18.dep_00760444;
  if L0 <> nil then begin
F14 := L0.FC;
Exit;
end;
  F14 := '';
end;
end.
