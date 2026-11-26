unit GB004D3030;
//SYM sub_004D3030
//SIZE 113
interface
type
TOb = class(TObject) Pad0: array[0..$14-5] of Byte; F14: Integer; end;
TE = class(TObject) end;
TDE = class(TE) constructor dep_00410E10(const Msg: AnsiString; const Args: array of const); end;
TDEC = class of TDE;
var
  dep_008FC59C: Pointer;
  dep_004D2FC4: TDEC;
function dep_00407AE0(R: Pointer): AnsiString;
procedure sub_004D3030(var A: TOb);
implementation
constructor TDE.dep_00410E10(const Msg: AnsiString; const Args: array of const); begin end;
function dep_00407AE0(R: Pointer): AnsiString; begin end;
procedure sub_004D3030(var A: TOb);
begin
  raise dep_004D2FC4.dep_00410E10(dep_00407AE0(dep_008FC59C), [A.F14]);
end;
end.
