unit GB00883280;
interface
{$G+}
uses GC00883280;
type
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008974F4(const Name: AnsiString; const Def: TVec3; N: Integer): TVec3;
  function dep_008968D4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TE4 = class(TObject)
  procedure dep_00884570(N: TN);
end;
TX = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Byte;
  Pad1: array[0..18] of Byte;
  F6C: Single;
  F70: Single;
  F74: Single;
  F78: Integer;
  F7C: Single;
  F80: TVec3;
  Pad2: array[0..15] of Byte;
  F9C: Boolean;
  F9D: Boolean;
  F9E: Boolean;
  F9F: Boolean;
  FA0: Boolean;
  FA1: Boolean;
  Pad3: array[0..1] of Byte;
  FA4: Single;
  FA8: Single;
  FAC: TVec4;
  FBC: TVec4;
  FCC: Single;
  FD0: Single;
  FD4: Single;
  FD8: TVec3;
  FE4: TE4;
  FE8: Single;
  FEC: Single;
  procedure dep_00883EBC;
  procedure dep_008831B4(const S: AnsiString);
  procedure dep_00883060(const V: TVec3);
  procedure dep_008830C8(V: Single);
  function dep_00883ED4(I: Integer): TE4;
  function sub_00883280(R: TN): Boolean;
end;
var dep_008FAF70: array[0..2] of AnsiString;
function dep_00895358(const Arr: array of AnsiString; const S: AnsiString; Def: Integer): Integer;
implementation
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_008974F4(const Name: AnsiString; const Def: TVec3; N: Integer): TVec3; begin Result := Def; end;
function TN.dep_008968D4(const Name: AnsiString; const Def: TVec4; N: Integer): TVec4; begin Result := Def; end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
procedure TE4.dep_00884570(N: TN); begin end;
procedure TX.dep_00883EBC; begin end;
procedure TX.dep_008831B4(const S: AnsiString); begin end;
procedure TX.dep_00883060(const V: TVec3); begin end;
procedure TX.dep_008830C8(V: Single); begin end;
function TX.dep_00883ED4(I: Integer): TE4; begin Result := nil; end;
function dep_00895358(const Arr: array of AnsiString; const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TX.sub_00883280(R: TN): Boolean;
var I: Integer;
begin
  Result := False;
  if R <> nil then begin
    dep_00883EBC;
    F58 := dep_00895358(dep_008FAF70, R.dep_00896BAC('FXRenderMode', ''), 0);
    dep_008831B4(R.dep_00896BAC('MaterialName', ''));
    F6C := R.dep_00896B1C('MatScrollSpeed', 0);
    F70 := R.dep_00896B1C('LineWidth', 1);
    F74 := R.dep_00896B1C('Frequency', 0);
    F78 := R.dep_00896A8C('MaxPoints', 20);
    F7C := R.dep_00896B1C('MinStep', 1);
    F80 := R.dep_008974F4('Offset', dep_008F4A98, 3);
    dep_00883060(R.dep_008974F4('UpVector', dep_008F4A74, 3));
    dep_008830C8(R.dep_00896B1C('UpVectorCameraFactor', 0));
    F9D := R.dep_008967B4('RayCast', False);
    F9E := R.dep_008967B4('Repeatable', False);
    F9F := R.dep_008967B4('UseSorting', False);
    FA0 := R.dep_008967B4('InternSorting', False);
    FA1 := R.dep_008967B4('WriteZ', False);
    F9C := R.dep_008967B4('AutoDivide', False);
    FAC := R.dep_008968D4('SmoothEndColor', dep_008F4B04, 4);
    FBC := R.dep_008968D4('SmoothStartColor', dep_008F4B04, 4);
    FA8 := R.dep_00896B1C('SmoothAlphaStartLength', 0);
    FA4 := R.dep_00896B1C('SmoothAlphaEndLength', 0);
    FCC := R.dep_00896B1C('DispersionMatScrollSpeed', 0);
    FD0 := R.dep_00896B1C('DispersionFrequency', 0);
    FD4 := R.dep_00896B1C('DispersionLineWidth', 0);
    FD8 := R.dep_008974F4('DispersionOffset', dep_008F4A98, 3);
    FE4.dep_00884570(R.dep_008959F8('DispersionPresset'));
    FE8 := R.dep_00896B1C('DispersionPhaseOffset', 0);
    FEC := R.dep_00896B1C('DispersionMatOffset', 0);
    R := R.dep_008959F8('Presets');
    if R <> nil then
      for I := 0 to R.dep_008959B0 - 1 do
        dep_00883ED4(-1).dep_00884570(R.dep_00895D5C(I));
    Result := True;
  end;
end;
end.
