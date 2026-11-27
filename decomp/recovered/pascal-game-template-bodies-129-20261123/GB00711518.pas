unit GB00711518;
interface
{$G+}
uses GC00711518;
type
TNode = class(TObject) end;
TF30 = class(TObject) procedure dep_0057B1C4(W: Integer); end;
TF54 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TF30;
  procedure dep_0057C9F4(I: Integer);
  procedure dep_0057D328(I: Integer);
end;
TF68 = class(TObject) procedure dep_00742054(N: TNode); end;
TF190 = class(TObject) procedure dep_0085AB08(I: Integer); end;
TFC4 = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TF190;
  procedure dep_0081EA78(I: Integer);
end;
TF144 = class(TObject)
  Pad0: array[0..$104-5] of Byte;
  F104: Boolean;
end;
TF34 = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: TFC4;
  Pad1: array[0..$144-$C8-1] of Byte;
  F144: TF144;
  Pad2: array[0..$160-$148-1] of Byte;
  F160: Boolean;
  F161: Boolean;
  F162: Boolean;
  procedure dep_005DB274(I: Integer);
  procedure dep_005DC58C(B: Boolean);
end;
TF58 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TF34;
end;
TF28 = class(TObject)
  F4: Byte;
  procedure dep_00851D04(I: Integer);
end;
TF5C = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TF28;
end;
TF88b = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
end;
TF50 = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: TF88b;
end;
TSnd = class(TObject)
  procedure dep_005157E4(S: Single);
  procedure dep_005157A0(S: Single);
  procedure dep_00515828(S: Single);
  procedure dep_0051586C(S: Single);
  procedure dep_0051572C(S: Single);
  procedure dep_00515CB4(S: Single);
end;
TF88 = class(TObject)
  function dep_008351CC: TSnd;
end;
TFCC = class(TObject)
  Pad0: array[0..$180-5] of Byte;
  F180: Boolean;
  F181: Boolean;
  Pad1: array[0..$184-$182-1] of Byte;
  F184: Boolean;
end;
TFB4 = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TFCC;
end;
TR = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: TFB4;
end;
TX = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TF50;
  F54: TF54;
  F58: TF58;
  F5C: TF5C;
  Pad1: array[0..$68-$60-1] of Byte;
  F68: TF68;
  Pad2: array[0..$88-$6C-1] of Byte;
  F88: TF88;
  Pad3: array[0..$1D1-$8C-1] of Byte;
  F1D1: Boolean;
  procedure dep_00717968(I: Integer);
  function dep_007101F0: TR;
  procedure sub_00711518(N: TNode);
end;
function dep_00896A8C(N: TNode; const S: string; D: Integer): Integer;
function dep_008967B4(N: TNode; const S: string; D: Boolean): Boolean;
function dep_00896BAC(N: TNode; const S: string; const D: string): string;
function dep_00896B1C(N: TNode; const S: string; D: Single): Single;
function dep_008959F8(N: TNode; const S: string): TNode;
function dep_00895358(const A: array of string; const S: string; D: Integer): Integer;
function dep_0057A4BC(W, H, B, F: Integer): Word;
function dep_005DA9FC(const S: string): Integer;
function dep_00858A40(const S: string): Integer;
function dep_0088D8F0: Byte;
procedure dep_0088D8E8(I: Integer);
implementation
procedure TF30.dep_0057B1C4(W: Integer); begin end;
procedure TF54.dep_0057C9F4(I: Integer); begin end;
procedure TF54.dep_0057D328(I: Integer); begin end;
procedure TF68.dep_00742054(N: TNode); begin end;
procedure TF190.dep_0085AB08(I: Integer); begin end;
procedure TFC4.dep_0081EA78(I: Integer); begin end;
procedure TF34.dep_005DB274(I: Integer); begin end;
procedure TF34.dep_005DC58C(B: Boolean); begin end;
procedure TF28.dep_00851D04(I: Integer); begin end;
procedure TSnd.dep_005157E4(S: Single); begin end;
procedure TSnd.dep_005157A0(S: Single); begin end;
procedure TSnd.dep_00515828(S: Single); begin end;
procedure TSnd.dep_0051586C(S: Single); begin end;
procedure TSnd.dep_0051572C(S: Single); begin end;
procedure TSnd.dep_00515CB4(S: Single); begin end;
function TF88.dep_008351CC: TSnd; begin Result := nil; end;
procedure TX.dep_00717968(I: Integer); begin end;
function TX.dep_007101F0: TR; begin Result := nil; end;
function dep_00896A8C(N: TNode; const S: string; D: Integer): Integer; begin Result := 0; end;
function dep_008967B4(N: TNode; const S: string; D: Boolean): Boolean; begin Result := False; end;
function dep_00896BAC(N: TNode; const S: string; const D: string): string; begin Result := ''; end;
function dep_00896B1C(N: TNode; const S: string; D: Single): Single; begin Result := 0; end;
function dep_008959F8(N: TNode; const S: string): TNode; begin Result := nil; end;
function dep_00895358(const A: array of string; const S: string; D: Integer): Integer; begin Result := 0; end;
function dep_0057A4BC(W, H, B, F: Integer): Word; begin Result := 0; end;
function dep_005DA9FC(const S: string): Integer; begin Result := 0; end;
function dep_00858A40(const S: string): Integer; begin Result := 0; end;
function dep_0088D8F0: Byte; begin Result := 0; end;
procedure dep_0088D8E8(I: Integer); begin end;
procedure TX.sub_00711518(N: TNode);
var W: Integer;
begin
if N <> nil then
begin
  if (dep_00896A8C(N, 'ScreenResolution.Width', 0) <= 0) or (dep_00896A8C(N, 'ScreenResolution.Height', 0) <= 0) then
    W := 0
  else
    W := dep_0057A4BC(dep_00896A8C(N, 'ScreenResolution.Width', 0), dep_00896A8C(N, 'ScreenResolution.Height', 0), $20, dep_00896A8C(N, 'ScreenResolution.Frequency', 0));
  F54.F30.dep_0057B1C4(W);
  F68.dep_00742054(dep_008959F8(N, 'GameManager'));
  F58.F34.dep_005DB274(dep_005DA9FC(dep_00896BAC(N, 'HDRType', '')));
  F58.F34.F160 := dep_008967B4(N, 'DOFEnable', True);
  F58.F34.F161 := dep_008967B4(N, 'SSAOEnable', False);
  F58.F34.F162 := dep_008967B4(N, 'FXAAEnable', False);
  dep_00717968(dep_00895358(dep_008F4D04, dep_00896BAC(N, 'AntiAliasing', ''), 0));
  F54.dep_0057C9F4(dep_00895358(dep_008F4D1C, dep_00896BAC(N, 'VSyncMode', ''), 1));
  F54.dep_0057D328(dep_00895358(dep_008F59B0, dep_00896BAC(N, 'TextureFilteringQuality', ''), 0));
  dep_0088D8E8(dep_00896A8C(N, 'DDSDetailLevel', dep_0088D8F0));
  F5C.F28.dep_00851D04(dep_00895358(dep_008FAB7C, dep_00896BAC(N, 'WaterReflection', ''), F5C.F28.F4));
  F58.F34.FC4.dep_0081EA78(dep_00896A8C(N, 'ShadowMap', $400));
  F58.F34.dep_005DC58C(dep_008967B4(N, 'ShadowMapEnabled', True));
  F58.F34.F144.F104 := dep_008967B4(N, 'HorizonRenderEnabled', False);
  F58.F34.FC4.F190.dep_0085AB08(dep_00858A40(dep_00896BAC(N, 'ShaderType', '')));
  dep_007101F0.FB4.FCC.F180 := dep_008967B4(N, 'CoverEnabled', False);
  dep_007101F0.FB4.FCC.F181 := dep_008967B4(N, 'CoverPPLEnabled', False);
  dep_007101F0.FB4.FCC.F184 := dep_008967B4(N, 'SelfShadowingTerrain', False);
  F50.F88.F18 := dep_008967B4(N, 'PFX', True);
  if F88.dep_008351CC <> nil then
  begin
    F88.dep_008351CC.dep_005157E4(dep_00896B1C(N, 'Sound.svgMusic', 1));
    F88.dep_008351CC.dep_005157A0(dep_00896B1C(N, 'Sound.svgAmbient', 1));
    F88.dep_008351CC.dep_00515828(dep_00896B1C(N, 'Sound.svgSFX', 1));
    F88.dep_008351CC.dep_0051586C(dep_00896B1C(N, 'Sound.svgVoice', 1));
    F88.dep_008351CC.dep_0051572C(dep_00896B1C(N, 'Sound.svgInterface', 1));
    F88.dep_008351CC.dep_00515CB4(dep_00896B1C(N, 'Sound.Master', 1));
  end;
  F1D1 := dep_008967B4(N, 'UseMultithreadedMode', True);
end;
end;
end.
