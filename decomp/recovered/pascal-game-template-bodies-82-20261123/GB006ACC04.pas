unit GB006ACC04;
interface
type
TC = class(TObject)
  procedure dep_007A4A90;
end;
TB = class(TObject)
  function dep_007A4B94: TC;
end;
TS = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TB;
end;
TG = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: Boolean;
  function dep_00705DBC: TS;
end;
function dep_00705944: TG;
procedure sub_006ACC04;
implementation
procedure TC.dep_007A4A90; begin end;
function TB.dep_007A4B94: TC; begin Result := nil; end;
function TG.dep_00705DBC: TS; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006ACC04;
begin
  dep_00705944.F6C := True;
  if (dep_00705944.dep_00705DBC <> nil) and (dep_00705944.dep_00705DBC.F44.dep_007A4B94 <> nil) then
    dep_00705944.dep_00705DBC.F44.dep_007A4B94.dep_007A4A90;
  dep_00705944.F6C := False;
end;
end.
