unit GB0089F5F8;
interface
type
TGrid = class(TObject)
  Pad0: array[0..$24C-5] of Byte;
  F24C: Integer;
  function dep_005F085C(ACol, ARow: Integer): AnsiString;
end;
TV = class(TObject)
  procedure dep_00865314;
  procedure dep_00865534(const A, B: AnsiString);
end;
TAIXVarsEditor = class(TObject)
  Pad0: array[0..$2F8-5] of Byte;
  F2F8: TGrid;
  Pad1: array[0..$314-$2FC-1] of Byte;
  F314: TV;
  procedure dep_0089F468;
  procedure ButtonApplyClick(Sender: TObject);
end;
implementation
function TGrid.dep_005F085C(ACol, ARow: Integer): AnsiString; begin end;
procedure TV.dep_00865314; begin end;
procedure TV.dep_00865534(const A, B: AnsiString); begin end;
procedure TAIXVarsEditor.dep_0089F468; begin end;
procedure TAIXVarsEditor.ButtonApplyClick(Sender: TObject);
var I: Integer;
begin
  if F314 <> nil then begin
    F314.dep_00865314;
    for I := 1 to F2F8.F24C - 1 do
      if F2F8.dep_005F085C(1, I) <> '' then
        F314.dep_00865534(F2F8.dep_005F085C(1, I), F2F8.dep_005F085C(2, I));
    dep_0089F468;
  end;
end;
end.
