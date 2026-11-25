unit GB00711C38;
interface
{$G+}
uses GC00711C38;
type
TW = class(TObject)
  procedure dep_008970B0(const Name: AnsiString; V: Integer);
  function dep_00895430(const Name: AnsiString): TW;
  procedure dep_008971C4(const Name: AnsiString; const V: AnsiString);
  procedure dep_00896E90(const Name: AnsiString; B: Boolean);
  procedure dep_0089713C(const Name: AnsiString; V: Single);
end;
T30 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  Pad1: array[0..167] of Byte;
  FE4: Integer;
end;
T54 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: T30;
  function dep_0057C9EC: TE2;
  function dep_0057D3A0: TE3;
end;
T68 = class(TObject)
  procedure dep_0074206C(N: TW);
end;
T190 = class(TObject)
  Pad0: array[0..123] of Byte;
  F80: Byte;
end;
TC4 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: T190;
  function dep_0081EA70: Integer;
end;
T144 = class(TObject)
  Pad0: array[0..255] of Byte;
  F104: Boolean;
end;
T34 = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: TC4;
  Pad1: array[0..10] of Byte;
  FD3: Boolean;
  Pad2: array[0..111] of Byte;
  F144: T144;
  Pad3: array[0..4] of Byte;
  F14D: Byte;
  Pad4: array[0..17] of Byte;
  F160: Boolean;
  F161: Boolean;
  F162: Boolean;
end;
T58 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: T34;
end;
T28 = class(TObject)
  F4: TE4;
end;
T5C = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: T28;
end;
TCC = class(TObject)
  Pad0: array[0..379] of Byte;
  F180: Boolean;
  F181: Boolean;
  Pad1: array[0..1] of Byte;
  F184: Boolean;
end;
TB4 = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: TCC;
end;
T10 = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: TB4;
end;
T588 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Boolean;
end;
T50 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: T588;
end;
TS = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Single;
  function dep_0051577C: Single;
  function dep_00515770: Single;
  function dep_00515788: Single;
  function dep_00515794: Single;
  function dep_00515720: Single;
end;
T88 = class(TObject)
  function dep_008351CC: TS;
end;
TX = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: T50;
  F54: T54;
  F58: T58;
  F5C: T5C;
  Pad1: array[0..7] of Byte;
  F68: T68;
  Pad2: array[0..27] of Byte;
  F88: T88;
  Pad3: array[0..324] of Byte;
  F1D1: Boolean;
  function dep_00717998: TE1;
  function dep_007101F0: T10;
  procedure sub_00711C38(W: TW);
end;
function dep_005DA9DC(B: Byte): AnsiString;
function dep_00858A24(B: Byte): AnsiString;
function dep_0088D8F0: Byte;
implementation
procedure TW.dep_008970B0(const Name: AnsiString; V: Integer); begin end;
function TW.dep_00895430(const Name: AnsiString): TW; begin Result := nil; end;
procedure TW.dep_008971C4(const Name: AnsiString; const V: AnsiString); begin end;
procedure TW.dep_00896E90(const Name: AnsiString; B: Boolean); begin end;
procedure TW.dep_0089713C(const Name: AnsiString; V: Single); begin end;
function T54.dep_0057C9EC: TE2; begin Result := b0; end;
function T54.dep_0057D3A0: TE3; begin Result := c0; end;
procedure T68.dep_0074206C(N: TW); begin end;
function TC4.dep_0081EA70: Integer; begin Result := 0; end;
function TS.dep_0051577C: Single; begin Result := 0; end;
function TS.dep_00515770: Single; begin Result := 0; end;
function TS.dep_00515788: Single; begin Result := 0; end;
function TS.dep_00515794: Single; begin Result := 0; end;
function TS.dep_00515720: Single; begin Result := 0; end;
function T88.dep_008351CC: TS; begin Result := nil; end;
function TX.dep_00717998: TE1; begin Result := a0; end;
function TX.dep_007101F0: T10; begin Result := nil; end;
function dep_005DA9DC(B: Byte): AnsiString; begin Result := ''; end;
function dep_00858A24(B: Byte): AnsiString; begin Result := ''; end;
function dep_0088D8F0: Byte; begin Result := 0; end;
procedure TX.sub_00711C38(W: TW);
begin
  if W <> nil then begin
    W.dep_008970B0('ScreenResolution.Width', F54.F30.F34);
    W.dep_008970B0('ScreenResolution.Height', F54.F30.F38);
    W.dep_008970B0('ScreenResolution.Frequency', F54.F30.FE4);
    F68.dep_0074206C(W.dep_00895430('GameManager'));
    W.dep_008971C4('HDRType', dep_005DA9DC(F58.F34.F14D));
    W.dep_00896E90('DOFEnable', F58.F34.F160);
    W.dep_00896E90('SSAOEnable', F58.F34.F161);
    W.dep_00896E90('FXAAEnable', F58.F34.F162);
    W.dep_008971C4('AntiAliasing', dep_008F4D04[dep_00717998]);
    W.dep_008971C4('VSyncMode', dep_008F4D1C[F54.dep_0057C9EC]);
    W.dep_008971C4('TextureFilteringQuality', dep_008F59B0[F54.dep_0057D3A0]);
    W.dep_008970B0('DDSDetailLevel', dep_0088D8F0);
    W.dep_008971C4('WaterReflection', dep_008FAB7C[F5C.F28.F4]);
    W.dep_008970B0('ShadowMap', F58.F34.FC4.dep_0081EA70);
    W.dep_00896E90('ShadowMapEnabled', F58.F34.FD3);
    W.dep_00896E90('HorizonRenderEnabled', F58.F34.F144.F104);
    W.dep_008971C4('ShaderType', dep_00858A24(F58.F34.FC4.F190.F80));
    W.dep_00896E90('CoverEnabled', dep_007101F0.FB4.FCC.F180);
    W.dep_00896E90('CoverPPLEnabled', dep_007101F0.FB4.FCC.F181);
    W.dep_00896E90('SelfShadowingTerrain', dep_007101F0.FB4.FCC.F184);
    W.dep_00896E90('PFX', F50.F88.F18);
    if F88.dep_008351CC <> nil then begin
      W.dep_0089713C('Sound.svgMusic', F88.dep_008351CC.dep_0051577C);
      W.dep_0089713C('Sound.svgAmbient', F88.dep_008351CC.dep_00515770);
      W.dep_0089713C('Sound.svgSFX', F88.dep_008351CC.dep_00515788);
      W.dep_0089713C('Sound.svgVoice', F88.dep_008351CC.dep_00515794);
      W.dep_0089713C('Sound.svgInterface', F88.dep_008351CC.dep_00515720);
      W.dep_0089713C('Sound.Master', F88.dep_008351CC.F8);
    end;
    W.dep_00896E90('UseMultithreadedMode', F1D1);
  end;
end;
end.
