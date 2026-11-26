unit GB006CAA00;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TR = class(TObject)
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
  function dep_00896B1C(const N: AnsiString; D: Single): Single;
  function dep_00896A8C(const N: AnsiString; D: Integer): Integer;
  function dep_008968D4(const N: AnsiString; const D: TVec4; C: Integer): TVec4;
  function dep_0089847C(const N: AnsiString): Boolean;
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Boolean;
  Pad0: array[0..2] of Byte;
  F10, F14, F18, F1C: AnsiString;
  F20, F21, F22, F23, F24, F25, F26, F27, F28, F29: Boolean;
  Pad1: array[0..1] of Byte;
  F2C, F30, F34, F38, F3C, F40, F44, F48: Single;
  F4C: Boolean;
  Pad2: array[0..2] of Byte;
  F50: AnsiString;
  F54, F58, F5C: Integer;
  F60, F61, F62, F63, F64, F65: Boolean;
  Pad3: array[0..1] of Byte;
  F68: TVec4;
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C(const S: AnsiString); virtual; abstract;
  procedure dep_006C910C(B: Boolean);
  procedure dep_004CC92C(B: Boolean);
  function sub_006CAA00(R: TR): Boolean;
end;
implementation
function TR.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
function TR.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TR.dep_00896B1C(const N: AnsiString; D: Single): Single; begin Result := 0; end;
function TR.dep_00896A8C(const N: AnsiString; D: Integer): Integer; begin Result := 0; end;
function TR.dep_008968D4(const N: AnsiString; const D: TVec4; C: Integer): TVec4; begin end;
function TR.dep_0089847C(const N: AnsiString): Boolean; begin Result := False; end;
procedure TX.dep_006C910C(B: Boolean); begin end;
procedure TX.dep_004CC92C(B: Boolean); begin end;
function TX.sub_006CAA00(R: TR): Boolean;
begin
  if R <> nil then begin
  V00C(R.dep_00896BAC('Name', F8));
  F10 := R.dep_00896BAC('OnInStartReachedState', F10);
  F14 := R.dep_00896BAC('OnInEndReachedState', F14);
  F18 := R.dep_00896BAC('OnOutStartReachedState', F18);
  F1C := R.dep_00896BAC('OnOutEndReachedState', F1C);
  F20 := R.dep_008967B4('OnInEndReachedDisable', F20);
  F21 := R.dep_008967B4('OnInEndReachedFreeEffect', F21);
  F22 := R.dep_008967B4('OnInEndReachedFreeOwner', F22);
  F23 := R.dep_008967B4('OnOutEndReachedDisable', F23);
  F24 := R.dep_008967B4('OnOutEndReachedFreeEffect', F24);
  F25 := R.dep_008967B4('OnOutEndReachedFreeOwner', F25);
  F26 := R.dep_008967B4('OnInEndReachedInvisible', F26);
  F27 := R.dep_008967B4('OnOutEndReachedInvisible', F27);
  F28 := R.dep_008967B4('InEnabled', F28);
  F29 := R.dep_008967B4('OutEnabled', F29);
  F2C := R.dep_00896B1C('InStartTime', F2C);
  F30 := R.dep_00896B1C('InEndTime', F30);
  F34 := R.dep_00896B1C('InStartAlpha', F34);
  F38 := R.dep_00896B1C('InEndAlpha', F38);
  F3C := R.dep_00896B1C('OutStartTime', F3C);
  F40 := R.dep_00896B1C('OutEndTime', F40);
  F44 := R.dep_00896B1C('OutStartAlpha', F44);
  F48 := R.dep_00896B1C('OutEndAlpha', F48);
  F4C := R.dep_008967B4('IgnoreFrameBlend', F4C);
  F50 := R.dep_00896BAC('AnimNameOnly', F50);
  F54 := R.dep_00896A8C('AnimIndOnly', F54);
  F58 := R.dep_00896A8C('AnimStartFrame', F58);
  F5C := R.dep_00896A8C('AnimEndFrame', F5C);
  F60 := R.dep_008967B4('ZWrite', F60);
  F60 := R.dep_008967B4('UseZWrite', F60);
  F61 := R.dep_008967B4('UseBlend', F61);
  F62 := R.dep_008967B4('UseAlpha', F62);
  F63 := R.dep_008967B4('UseColor', F63);
  F64 := R.dep_008967B4('UseCull', F64);
  dep_006C910C(R.dep_008967B4('UseOwnerAlpha', F65));
  F68 := R.dep_008968D4('Color', F68, 4);
  if R.dep_0089847C('RenderDeferred') then
    dep_004CC92C(R.dep_008967B4('RenderDeferred', FC))
  else
    dep_004CC92C(R.dep_008967B4('Deferred', FC));
  Result := True;
  end else
    Result := False;
end;
end.
