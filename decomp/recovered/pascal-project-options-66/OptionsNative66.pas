unit OptionsNative66;
interface
type
TShaderMode = type Byte;
THDRMode = type Byte;
TAA = (aaDefault,aaNone,aa2x,aa2xHQ,aa4x,aa4xHQ);
TVSync = (vsmSync,vsmNoSync);
TWaterMode = (wrmLow,wrmMedium,wrmHigh,wrmUltra);
TFilter = (tfNone,tfIsotropic,tfAnisotropic,tfAnisotropic4x,tfAnisotropic8x,tfAnisotropic16x);
TDDS = 0..127;
TShader = class;
TShadows = class;
TCover = class;
TTerrain = class;
THorizon = class;
TBorders = class;
TProject = class;
TPfx = class;
TLibraries = class;
TRenderContext = class;
TWaterSettings = class;
TWater = class;
TActiveSound = class;
TSound = class;
TWorld = class;
TRuntime = class;
TShader = class
public
Pad4: array[0..123] of Byte;
Mode: TShaderMode;
procedure SetMode(Value: TShaderMode);
end;
TShadows = class
public
Pad4: array[0..175] of Byte;
Width: Integer;
Pad184: array[0..215] of Byte;
Shader: TShader;
procedure SetWidth(Value: Integer);
procedure SetHeight(Value: Integer);
end;
TCover = class
public
Pad4: array[0..356] of Byte;
WaterReflectionDirty: Boolean;
Pad362: array[0..21] of Byte;
Enabled: Boolean;
PPL: Boolean;
Pad386: array[0..1] of Byte;
SelfShadowing: Boolean;
end;
TTerrain = class
public
Pad4: array[0..199] of Byte;
Cover: TCover;
end;
THorizon = class
public
Pad4: array[0..255] of Byte;
Enabled: Boolean;
procedure Rebuild;
end;
TBorders = class
public
Pad4: array[0..95] of Byte;
Visible: Boolean;
Pad101: array[0..246] of Byte;
Enabled: Boolean;
procedure SetEnabled(Value: Boolean);
procedure Slot0; virtual;
procedure Slot1; virtual;
procedure Slot2; virtual;
procedure Slot3; virtual;
procedure Slot4; virtual;
procedure Slot5; virtual;
procedure Slot6; virtual;
procedure Slot7; virtual;
procedure Slot8; virtual;
procedure Slot9; virtual;
procedure Slot10; virtual;
procedure Slot11; virtual;
procedure Slot12; virtual;
procedure Slot13; virtual;
procedure SetVisible(Value: Boolean); virtual;
end;
TProject = class
public
Pad4: array[0..175] of Byte;
Terrain: TTerrain;
Pad184: array[0..11] of Byte;
Shadows: TShadows;
Pad200: array[0..10] of Byte;
ShadowMapEnabled: Boolean;
Pad212: array[0..111] of Byte;
Horizon: THorizon;
Pad328: array[0..4] of Byte;
HDR: THDRMode;
Pad334: array[0..1] of Byte;
Borders: TBorders;
Pad340: array[0..11] of Byte;
DOF: Boolean;
SSAO: Boolean;
FXAA: Boolean;
procedure SetHDR(Value: THDRMode);
procedure SetShadowMapEnabled(Value: Boolean);
end;
TPfx = class
public
Pad4: array[0..19] of Byte;
Enabled: Boolean;
end;
TLibraries = class
public
Pad4: array[0..31] of Byte;
Tiles: AnsiString;
Pad40: array[0..19] of Byte;
Grass: AnsiString;
Pad64: array[0..35] of Byte;
Decals: AnsiString;
Pad104: array[0..31] of Byte;
Pfx: TPfx;
Pad140: array[0..15] of Byte;
Materials: AnsiString;
Pad160: array[0..3] of Byte;
Geometry: AnsiString;
procedure Reload(Value: Boolean);
procedure SetTiles(const Value: AnsiString);
procedure SetDecals(const Value: AnsiString);
procedure SetMaterials(const Value: AnsiString);
procedure SetGeometry(const Value: AnsiString);
procedure SetGrass(const Value: AnsiString);
end;
TRenderContext = class
public
function GetVSync: TVSync;
procedure SetVSync(Value: TVSync);
function GetFilter: TFilter;
procedure SetFilter(Value: TFilter);
end;
TWaterSettings = class
public
Mode: TWaterMode;
procedure SetMode(Value: TWaterMode);
end;
TWater = class
public
Pad4: array[0..35] of Byte;
Settings: TWaterSettings;
end;
TActiveSound = class
public
Pad4: array[0..3] of Byte;
MasterVolume: Single;
procedure SetMusic(Value: Single);
function GetMusic: Single;
procedure SetAmbient(Value: Single);
function GetAmbient: Single;
procedure SetSFX(Value: Single);
function GetSFX: Single;
procedure SetVoice(Value: Single);
function GetVoice: Single;
procedure SetInterface(Value: Single);
function GetInterface: Single;
procedure SetMaster(Value: Single);
end;
TSound = class
public
function Active: TActiveSound;
end;
TWorld = class
public
Pad4: array[0..75] of Byte;
Libraries: TLibraries;
RenderContext: TRenderContext;
Pad88: array[0..3] of Byte;
Water: TWater;
Pad96: array[0..39] of Byte;
Sound: TSound;
Pad140: array[0..324] of Byte;
Multithreaded: Boolean;
function GetAA: TAA;
procedure SetAA(Value: TAA);
function Project: TProject;
procedure SetMultithreaded(Value: Boolean);
end;
TRuntime = class
public
Pad4: array[0..71] of Byte;
World: TWorld;
end;
var AANames: array[0..5] of AnsiString; VSyncNames: array[0..1] of AnsiString; WaterNames: array[0..3] of AnsiString; FilterNames: array[0..5] of AnsiString;
function Runtime: TRuntime;
function SameText(const A,B: AnsiString): Boolean;
function ParseBool(const Text: AnsiString; Default: Boolean): Boolean;
function BoolText(Value, UseNames: Boolean): AnsiString;
function ParseInteger(const Text: AnsiString; Default: Integer): Integer;
function IntegerText(Value: Integer): AnsiString;
function ParseShader(const Text: AnsiString): TShaderMode;
function ShaderText(Value: TShaderMode): AnsiString;
function ParseHDR(const Text: AnsiString): THDRMode;
function HDRText(Value: THDRMode): AnsiString;
function GetDDS: TDDS;
procedure SetDDS(Value: TDDS);
function NameIndex(const Names: array of AnsiString; const Text: AnsiString; Default: Integer): Integer;
function ParseVolume(const Text: AnsiString; Default: Extended): Single;
function VolumeText(Value: Extended): AnsiString;
implementation
uses SysUtils;
procedure TShader.SetMode(Value: TShaderMode);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TProject.SetHDR(Value: THDRMode);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TProject.SetShadowMapEnabled(Value: Boolean);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TShadows.SetWidth(Value: Integer);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TShadows.SetHeight(Value: Integer);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure THorizon.Rebuild;
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TBorders.SetEnabled(Value: Boolean);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TBorders.Slot0; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot1; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot2; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot3; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot4; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot5; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot6; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot7; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot8; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot9; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot10; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot11; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot12; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.Slot13; begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TBorders.SetVisible(Value: Boolean); begin raise Exception.Create('Retained native boundary; facade must not execute'); end;
procedure TLibraries.Reload(Value: Boolean);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TLibraries.SetTiles(const Value: AnsiString);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TLibraries.SetDecals(const Value: AnsiString);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TLibraries.SetMaterials(const Value: AnsiString);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TLibraries.SetGeometry(const Value: AnsiString);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TLibraries.SetGrass(const Value: AnsiString);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function TWorld.GetAA: TAA;
begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := TAA(0); end;
procedure TWorld.SetAA(Value: TAA);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function TRenderContext.GetVSync: TVSync;
begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := TVSync(0); end;
procedure TRenderContext.SetVSync(Value: TVSync);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function TRenderContext.GetFilter: TFilter;
begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := TFilter(0); end;
procedure TRenderContext.SetFilter(Value: TFilter);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
procedure TWaterSettings.SetMode(Value: TWaterMode);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function TWorld.Project: TProject;
begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := nil; end;
procedure TWorld.SetMultithreaded(Value: Boolean);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function TSound.Active: TActiveSound;
begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := nil; end;
procedure TActiveSound.SetMusic(Value: Single);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function TActiveSound.GetMusic: Single;
begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := 0; end;
procedure TActiveSound.SetAmbient(Value: Single);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function TActiveSound.GetAmbient: Single;
begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := 0; end;
procedure TActiveSound.SetSFX(Value: Single);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function TActiveSound.GetSFX: Single;
begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := 0; end;
procedure TActiveSound.SetVoice(Value: Single);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function TActiveSound.GetVoice: Single;
begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := 0; end;
procedure TActiveSound.SetInterface(Value: Single);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function TActiveSound.GetInterface: Single;
begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := 0; end;
procedure TActiveSound.SetMaster(Value: Single);
begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function Runtime: TRuntime; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := nil; end;
function SameText(const A,B: AnsiString): Boolean; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := False; end;
function ParseBool(const Text: AnsiString; Default: Boolean): Boolean; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := Default; end;
function BoolText(Value, UseNames: Boolean): AnsiString; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := ''; end;
function ParseInteger(const Text: AnsiString; Default: Integer): Integer; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := Default; end;
function IntegerText(Value: Integer): AnsiString; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := ''; end;
function ParseShader(const Text: AnsiString): TShaderMode; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := 0; end;
function ShaderText(Value: TShaderMode): AnsiString; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := ''; end;
function ParseHDR(const Text: AnsiString): THDRMode; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := 0; end;
function HDRText(Value: THDRMode): AnsiString; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := ''; end;
function GetDDS: TDDS; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := 0; end;
procedure SetDDS(Value: TDDS); begin raise Exception.Create('Retained native boundary; facade must not execute');  end;
function NameIndex(const Names: array of AnsiString; const Text: AnsiString; Default: Integer): Integer; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := Default; end;
function ParseVolume(const Text: AnsiString; Default: Extended): Single; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := Default; end;
function VolumeText(Value: Extended): AnsiString; begin raise Exception.Create('Retained native boundary; facade must not execute'); Result := '';  end;
end.