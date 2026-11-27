unit GB00891364;
{$G+}
interface
uses GC00891364;
type
TOpts = set of 0..31;
TD0043ED70 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TOpts;
  Pad1: array[0..$70-$60-1] of Byte;
  F70: string;
  Pad2: array[0..3] of Byte;
  F78: string;
  constructor dep_0043ED70(AOwner: TObject);
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V0A; virtual;
  procedure V0B; virtual;
  procedure V0C; virtual;
  procedure V0D; virtual;
  procedure V0E; virtual;
  function V0F: Boolean; virtual;
  function dep_0043F5B8: string;
end;
TD0043ED70C = class of TD0043ED70;
var dep_0043E558: TD0043ED70C;
function sub_00891364(var S: string; const Name: string): Boolean;
implementation
constructor TD0043ED70.dep_0043ED70(AOwner: TObject); begin end;
procedure TD0043ED70.V00; begin end;
procedure TD0043ED70.V01; begin end;
procedure TD0043ED70.V02; begin end;
procedure TD0043ED70.V03; begin end;
procedure TD0043ED70.V04; begin end;
procedure TD0043ED70.V05; begin end;
procedure TD0043ED70.V06; begin end;
procedure TD0043ED70.V07; begin end;
procedure TD0043ED70.V08; begin end;
procedure TD0043ED70.V09; begin end;
procedure TD0043ED70.V0A; begin end;
procedure TD0043ED70.V0B; begin end;
procedure TD0043ED70.V0C; begin end;
procedure TD0043ED70.V0D; begin end;
procedure TD0043ED70.V0E; begin end;
function TD0043ED70.V0F: Boolean; begin Result := False; end;
function TD0043ED70.dep_0043F5B8: string; begin Result := ''; end;
function sub_00891364(var S: string; const Name: string): Boolean;
var Dlg: TD0043ED70;
begin
  Dlg := dep_0043E558.dep_0043ED70(dep_00900034);
  try
    Dlg.F5C := [2, 3, 12];
    if Name <> '' then Dlg.F70 := Name;
    Dlg.F78 := S;
    Result := Dlg.V0F;
    if Result then S := Dlg.dep_0043F5B8;
  finally
    Dlg.Free;
  end;
end;
end.
