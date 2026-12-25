unit XPHDR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWPersistentClasses, OSWSerializer, OSWTexture, XLightShader, XLightPatterns,
  XPHDRGaussShader, XPHDRFilterShader, XPHDRToneMapShader;

type
  TXPHDR = class;
  TXPHDRItem = class;
  TXPHDRCollection = class;

  { InstanceSize 124 }
  TXPHDR = class(TObject)
  public
    FGaussShader: TXPHDRGaussShader; // +4
    FFilterShader: TXPHDRFilterShader; // +8
    FToneMapShader: TXPHDRToneMapShader; // +C
    FField0174: TOSWTextureHandle; // +10
    FDepthTexture: TOSWTextureHandle; // +14
    FField0749: TOSWTextureHandle; // +18
    FField0133: TOSWTextureHandle; // +1C
    FField0376: TOSWTextureHandle; // +20
    FField0509: TOSWFBOHandle; // +24
    FField0510: TOSWRBOHandle; // +28
    FField0511: TOSWRBOHandle; // +2C
    FColorBuffer: TOSWFBOHandle; // +30
    FField0748: TOSWFBOHandle; // +34
    FField0130: TOSWFBOHandle; // +38
    FField0373: TOSWFBOHandle; // +3C
    FEnabled: Boolean; // +40
    FRendering: Boolean; // +41
    FWidth: Integer; // +44
    FHeight: Integer; // +48
    FField0134: Integer; // +4C
    FField0131: Integer; // +50
    FField0513: Boolean; // +54
    FField0132: Boolean; // +55
    FField0173: Boolean; // +56
    FField0220: Boolean; // +57
    FField0217: Boolean; // +58
    Member0035: Integer; // +5C
    Member1034: Integer; // +60
    FTextureTarget: Cardinal; // +64
    Presets: TXPHDRCollection; // +68
    FMaterialLibrary: TOSWMaterialLibrary; // +6C
    FField0997: string; // +70
    FField0319: string; // +74
    FMaxSamples: Integer; // +78
    destructor Destroy; override; // @005EB4EC
    constructor Create; // @005EB334
    procedure DestroyHandles; // @005EB5D0
    function IsFsaaAvailable(var rci: TRenderContextInfo): Boolean; // @005EB6AC
    procedure DoApply(const AValue: TRenderContextInfo; AObject: TObject); // @005EB704
    procedure DoUnApply(var rci: TRenderContextInfo); // @005EB894
    procedure RealLocationNeeded; // @005EB98C
    procedure DoHDRImage(const AValue: TRenderContextInfo); // @005EB9A0
    procedure DoRenderFinalImage(var rci: TRenderContextInfo); // @005EBA48
    procedure DoRenderFinalImageAdditive(var rci: TRenderContextInfo); // @005EBCD8
    procedure SetBaseTextureSize(Index, Index2: Integer); // @005EC428
    procedure SetBlurTextureSize(Index, Index2: Integer); // @005EC454
    procedure AllocateFsaaHandles(var rci: TRenderContextInfo); // @005EC470
    procedure DestroyFsaaHandles; // @005EC538
    procedure ReallocateFsaaHandles(var rci: TRenderContextInfo); // @005EC558
    procedure AllocateBaseTextureHandles(var rci: TRenderContextInfo); // @005EC578
    procedure AllocateDepthTextureHandles(var rci: TRenderContextInfo); // @005EC640
    procedure AllocateBlurTextureHandles(var rci: TRenderContextInfo); // @005EC70C
    procedure DestroyBaseTextureHandles; // @005EC954
    procedure DestroyDepthTextureHandles(var rci: TRenderContextInfo); // @005EC974
    procedure DestroyBlurTextureHandles; // @005EC998
    procedure ReallocateBaseTextureHandles(var rci: TRenderContextInfo); // @005EC9F0
    procedure ReallocateDepthTextureHandles(var rci: TRenderContextInfo); // @005ECA10
    procedure ReallocateBlurTextureHandles(var rci: TRenderContextInfo); // @005ECA30
    procedure DOFAttach(var rci: TRenderContextInfo); // @005ECA50
    procedure DOFUnAttach(var rci: TRenderContextInfo); // @005ECABC
    function GetFsaaSupport: Boolean; // @005ECB38
    function GetHDRSupport: Boolean; // @005ECB5C
    function GetDOFSupport: Boolean; // @005ECBA8
    function GetEnabled: Boolean; // @005ECBC8
    procedure SetDOFEnabled(Value: Boolean); // @005ECBE4
    function GetDOFEnabled: Boolean; // @005ECC10
    function GetContrastEnabled: Boolean; // @005ECC34
    procedure SetContrastEnabled(Value: Boolean); // @005ECC40
    function GetGammaEnabled: Boolean; // @005ECC4C
    procedure SetGammaEnabled(Value: Boolean); // @005ECC58
    procedure SetSSAOEnabled(Value: Boolean); // @005ECC64
    function GetSSAOEnabled: Boolean; // @005ECC90
    procedure SetFXAAEnabled(Value: Boolean); // @005ECCB4
    function GetFXAAEnabled: Boolean; // @005ECCE0
    procedure LoadShaderLibFromFile(const S: string); // @005ECD04
    procedure ReloadShaderLib; // @005ED824
    procedure DestroyShaderLib; // @005ED85C
    property FsaaSupport: Boolean read GetFsaaSupport; // ?
    property HDRSupport: Boolean read GetHDRSupport; // ?
    property DOFSupport: Boolean read GetDOFSupport; // ?
    property Enabled: Boolean read GetEnabled; // ?
    property DOFEnabled: Boolean read GetDOFEnabled write SetDOFEnabled;
    property ContrastEnabled: Boolean read GetContrastEnabled write SetContrastEnabled;
    property GammaEnabled: Boolean read GetGammaEnabled write SetGammaEnabled;
    property SSAOEnabled: Boolean read GetSSAOEnabled write SetSSAOEnabled;
    property FXAAEnabled: Boolean read GetFXAAEnabled write SetFXAAEnabled;
    property ColorBuffer: TOSWFBOHandle read FColorBuffer write FColorBuffer; // ?
    property DepthTexture: TOSWTextureHandle read FDepthTexture write FDepthTexture; // ?
    property FilterShader: TXPHDRFilterShader read FFilterShader write FFilterShader; // ?
    property Height: Integer read FHeight write FHeight; // ?
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write FMaterialLibrary; // ?
    property MaxSamples: Integer read FMaxSamples write FMaxSamples; // ?
    property Rendering: Boolean read FRendering write FRendering; // ?
    property TextureTarget: Cardinal read FTextureTarget write FTextureTarget; // ?
    property Width: Integer read FWidth write FWidth; // ?
  end;

  { InstanceSize 208 }
  TXPHDRItem = class(TObject)
  public
    FName: string; // +4
    FEnabled: Boolean; // +8
    FBlurOffset: Single; // +C
    FBlurNumPasses: Integer; // +10
    FHDRNumPasses: Integer; // +14
    FContrastBright: Single; // +18
    FContrastSaturate: Single; // +1C
    FContrastContrast: Single; // +20
    FContrastAvgLumR: Single; // +24
    FContrastAvgLumG: Single; // +28
    FContrastAvgLumB: Single; // +2C
    FContrastAfterBlur: Single; // +30
    FContrastVignetteInner: Single; // +34
    FContrastVignetteOuter: Single; // +38
    FContrastVignetteAdjust: Single; // +3C
    FTMBlurOpacity: Single; // +40
    FTMHDRIntencity: Single; // +44
    FTMMulColor: TVector; // +48
    FTMBrightMax: Single; // +58
    FDOFEnable: Boolean; // +5C
    FFocalLength: Single; // +60
    FFocalDNear: Single; // +64
    FFocalDFar: Single; // +68
    FHDRFilterColor: TVector; // +6C
    FHDRFilterStart: Single; // +7C
    FHDRFilterEnd: Single; // +80
    FHDRSmoothStart: Single; // +84
    FHDRSmoothEnd: Single; // +88
    FContrastEnabled: Boolean; // +8C
    FTwoSideHDREnabled: Boolean; // +8D
    FSecondHDRIndex: Integer; // +90
    FGammaEnabled: Boolean; // +94
    FGammaFade: Single; // +98
    FGammaTexName: string; // +9C
    FGammaTexture: TOSWLibMaterial; // +A0
    FSSAOEnable: Boolean; // +A4
    FSSAODepthMul: Single; // +A8
    FSSAODepthTolerance: Single; // +AC
    FSSAOCap: Single; // +B0
    FSSAOMultiplier: Single; // +B4
    FSSAORange: Single; // +B8
    FSSAOToneHDRIntMul: Single; // +BC
    FSSAOColor: TAffineVector; // +C0
    FFXAAEnable: Boolean; // +CC
    destructor Destroy; override; // @005EDA6C
    constructor Create; // @005ED8A4
    procedure SetupHDRSettings(Aphdr: TXPHDR; Full: Boolean); overload; // @005EDA94
    procedure SetupHDRSettings(Aphdr: TXPHDR; Value: Single; Value2: Boolean); overload; // @005EDC80
    procedure SetupHDRSettings(Aphdr: TXPHDR; K2: Single; T1: TXPHDRItem; T2, T3: Single; Full: Boolean); overload; // @005EE0E0
    procedure SetupLightSettings(LightShader: TXLightShader); // @005EF1C4
    procedure SetGammaTexName(const Value: string); // @005EF1C8
    procedure FromParserStruct(Values: TOSWParserStruct); // @005EF1E8
    procedure ToParserStruct(AParserStruct: TOSWParserStruct); // @005EFA34
    property BlurNumPasses: Integer read FBlurNumPasses write FBlurNumPasses; // ?
    property BlurOffset: Single read FBlurOffset write FBlurOffset; // ?
    property ContrastAfterBlur: Single read FContrastAfterBlur write FContrastAfterBlur; // ?
    property ContrastAvgLumB: Single read FContrastAvgLumB write FContrastAvgLumB; // ?
    property ContrastAvgLumG: Single read FContrastAvgLumG write FContrastAvgLumG; // ?
    property ContrastAvgLumR: Single read FContrastAvgLumR write FContrastAvgLumR; // ?
    property ContrastBright: Single read FContrastBright write FContrastBright; // ?
    property ContrastContrast: Single read FContrastContrast write FContrastContrast; // ?
    property ContrastEnabled: Boolean read FContrastEnabled write FContrastEnabled; // ?
    property ContrastSaturate: Single read FContrastSaturate write FContrastSaturate; // ?
    property ContrastVignetteAdjust: Single read FContrastVignetteAdjust write FContrastVignetteAdjust; // ?
    property ContrastVignetteInner: Single read FContrastVignetteInner write FContrastVignetteInner; // ?
    property ContrastVignetteOuter: Single read FContrastVignetteOuter write FContrastVignetteOuter; // ?
    property DOFEnable: Boolean read FDOFEnable write FDOFEnable; // ?
    property Enabled: Boolean read FEnabled write FEnabled; // ?
    property FocalDFar: Single read FFocalDFar write FFocalDFar; // ?
    property FocalDNear: Single read FFocalDNear write FFocalDNear; // ?
    property FocalLength: Single read FFocalLength write FFocalLength; // ?
    property FXAAEnable: Boolean read FFXAAEnable write FFXAAEnable; // ?
    property GammaEnabled: Boolean read FGammaEnabled write FGammaEnabled; // ?
    property GammaFade: Single read FGammaFade write FGammaFade; // ?
    property GammaTexName: string read FGammaTexName write SetGammaTexName;
    property GammaTexture: TOSWLibMaterial read FGammaTexture write FGammaTexture; // ?
    property HDRFilterColor: TVector read FHDRFilterColor write FHDRFilterColor; // ?
    property HDRFilterEnd: Single read FHDRFilterEnd write FHDRFilterEnd; // ?
    property HDRFilterStart: Single read FHDRFilterStart write FHDRFilterStart; // ?
    property HDRNumPasses: Integer read FHDRNumPasses write FHDRNumPasses; // ?
    property HDRSmoothEnd: Single read FHDRSmoothEnd write FHDRSmoothEnd; // ?
    property HDRSmoothStart: Single read FHDRSmoothStart write FHDRSmoothStart; // ?
    property Name: string read FName write FName; // ?
    property SecondHDRIndex: Integer read FSecondHDRIndex write FSecondHDRIndex; // ?
    property SSAOCap: Single read FSSAOCap write FSSAOCap; // ?
    property SSAOColor: TAffineVector read FSSAOColor write FSSAOColor; // ?
    property SSAODepthMul: Single read FSSAODepthMul write FSSAODepthMul; // ?
    property SSAODepthTolerance: Single read FSSAODepthTolerance write FSSAODepthTolerance; // ?
    property SSAOEnable: Boolean read FSSAOEnable write FSSAOEnable; // ?
    property SSAOMultiplier: Single read FSSAOMultiplier write FSSAOMultiplier; // ?
    property SSAORange: Single read FSSAORange write FSSAORange; // ?
    property SSAOToneHDRIntMul: Single read FSSAOToneHDRIntMul write FSSAOToneHDRIntMul; // ?
    property TMBlurOpacity: Single read FTMBlurOpacity write FTMBlurOpacity; // ?
    property TMBrightMax: Single read FTMBrightMax write FTMBrightMax; // ?
    property TMHDRIntencity: Single read FTMHDRIntencity write FTMHDRIntencity; // ?
    property TMMulColor: TVector read FTMMulColor write FTMMulColor; // ?
    property TwoSideHDREnabled: Boolean read FTwoSideHDREnabled write FTwoSideHDREnabled; // ?
    property upLightSettings: TXLightShader write SetupLightSettings; // ?
  end;

  { InstanceSize 24 }
  TXPHDRCollection = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    FCurrentHDRIndex: Integer; // +8
    FHDR: TXPHDR; // +C
    FLightShader: TXLightShader; // +10
    FLightPatterns: TXLightPatterns; // +14
    destructor Destroy; override; // @005F0140
    constructor Create; // @005F00F8
    procedure SetHDR(Aphdr: TXPHDR); // @005F0174
    procedure SetLightShader(ALightShader: TXLightShader); // @005F019C
    function Add: TXPHDRItem; // @005F01C0
    procedure Clear; // @005F01E4
    function Count: Integer; // @005F01F0
    procedure Delete(Index: Integer); // @005F01F8
    procedure ResetShaders; // @005F023C
    procedure UpdateShaders(Value: Single; Value2: Boolean); // @005F0248
    procedure UpdateDepthOfField(FocalLength, FocalDNear, FocalDFar: Single); // @005F02CC
    function Get(Index: Integer): TXPHDRItem; // @005F0384
    function GetIndexed(Index: Integer): TXPHDRItem; // @005F03A8
    procedure SetCurrentHDRIndex(Value: Integer); // @005F03B0
    procedure LoadFromFile(const FileName: string); // @005F0400
    procedure SaveToFile(const S: string); // @005F04D0
    procedure SaveToBinStream(Stream: TStream); // @005F05A0
    procedure LoadFromBinStream(Stream: TStream); // @005F05B8
    property Indexed[Index: Integer]: TXPHDRItem read GetIndexed; // ?
    property CurrentHDRIndex: Integer read FCurrentHDRIndex write SetCurrentHDRIndex;
    property Items: TPersistentObjectList read FItems write FItems; // ?
    property LightPatterns: TXLightPatterns read FLightPatterns write FLightPatterns; // ?
    property LightShader: TXLightShader read FLightShader write SetLightShader;
    property HDR: TXPHDR write SetHDR; // ?
  end;


implementation


constructor TXPHDR.Create; {@005EB334}
begin
end;

destructor TXPHDR.Destroy;
begin
  FGaussShader.Free;
  FFilterShader.Free;
  FToneMapShader.Free;
  DestroyBaseTextureHandles;
  DestroyBlurTextureHandles;
  FField0174.Free;
  FDepthTexture.Free;
  FField0749.Free;
  FField0133.Free;
  FField0376.Free;
  FField0509.DestroyDepthBuffer;
  FField0510.Destroy;
  FField0511.Destroy;
  FColorBuffer.DestroyDepthBuffer;
  FField0748.DestroyDepthBuffer;
  FField0130.DestroyDepthBuffer;
  FField0373.DestroyDepthBuffer;
  FColorBuffer.Free;
  FField0748.Free;
  FField0130.Free;
  FField0373.Free;
  FField0509.Free;
  FMaterialLibrary.Destroy;
  inherited Destroy;
end;

procedure TXPHDR.DestroyHandles; {@005EB5D0}
begin
end;

function TXPHDR.IsFsaaAvailable(var rci: TRenderContextInfo): Boolean; {@005EB6AC}
begin
end;

procedure TXPHDR.DoApply(const AValue: TRenderContextInfo; AObject: TObject); {@005EB704}
begin
end;

procedure TXPHDR.DoUnApply(var rci: TRenderContextInfo); {@005EB894}
begin
end;

procedure TXPHDR.RealLocationNeeded; {@005EB98C}
begin
end;

procedure TXPHDR.DoHDRImage(const AValue: TRenderContextInfo); {@005EB9A0}
begin
end;

procedure TXPHDR.DoRenderFinalImage(var rci: TRenderContextInfo); {@005EBA48}
begin
end;

procedure TXPHDR.DoRenderFinalImageAdditive(var rci: TRenderContextInfo); {@005EBCD8}
begin
end;

procedure TXPHDR.SetBaseTextureSize(Index, Index2: Integer); {@005EC428}
begin
end;

procedure TXPHDR.SetBlurTextureSize(Index, Index2: Integer); {@005EC454}
begin
end;

procedure TXPHDR.AllocateFsaaHandles(var rci: TRenderContextInfo); {@005EC470}
begin
end;

procedure TXPHDR.DestroyFsaaHandles; {@005EC538}
begin
end;

procedure TXPHDR.ReallocateFsaaHandles(var rci: TRenderContextInfo); {@005EC558}
begin
end;

procedure TXPHDR.AllocateBaseTextureHandles(var rci: TRenderContextInfo); {@005EC578}
begin
end;

procedure TXPHDR.AllocateDepthTextureHandles(var rci: TRenderContextInfo); {@005EC640}
begin
end;

procedure TXPHDR.AllocateBlurTextureHandles(var rci: TRenderContextInfo); {@005EC70C}
begin
end;

procedure TXPHDR.DestroyBaseTextureHandles; {@005EC954}
begin
end;

procedure TXPHDR.DestroyDepthTextureHandles(var rci: TRenderContextInfo); {@005EC974}
begin
end;

procedure TXPHDR.DestroyBlurTextureHandles; {@005EC998}
begin
end;

procedure TXPHDR.ReallocateBaseTextureHandles(var rci: TRenderContextInfo); {@005EC9F0}
begin
end;

procedure TXPHDR.ReallocateDepthTextureHandles(var rci: TRenderContextInfo); {@005ECA10}
begin
end;

procedure TXPHDR.ReallocateBlurTextureHandles(var rci: TRenderContextInfo); {@005ECA30}
begin
end;

procedure TXPHDR.DOFAttach(var rci: TRenderContextInfo); {@005ECA50}
begin
end;

procedure TXPHDR.DOFUnAttach(var rci: TRenderContextInfo); {@005ECABC}
begin
end;

function TXPHDR.GetFsaaSupport: Boolean; {@005ECB38}
begin
end;

function TXPHDR.GetHDRSupport: Boolean; {@005ECB5C}
begin
end;

function TXPHDR.GetDOFSupport: Boolean; {@005ECBA8}
begin
end;

function TXPHDR.GetEnabled: Boolean; {@005ECBC8}
begin
end;

procedure TXPHDR.SetDOFEnabled(Value: Boolean); {@005ECBE4}
begin
end;

function TXPHDR.GetDOFEnabled: Boolean; {@005ECC10}
begin
end;

function TXPHDR.GetContrastEnabled: Boolean; {@005ECC34}
begin
end;

procedure TXPHDR.SetContrastEnabled(Value: Boolean); {@005ECC40}
begin
end;

function TXPHDR.GetGammaEnabled: Boolean; {@005ECC4C}
begin
end;

procedure TXPHDR.SetGammaEnabled(Value: Boolean); {@005ECC58}
begin
end;

procedure TXPHDR.SetSSAOEnabled(Value: Boolean); {@005ECC64}
begin
end;

function TXPHDR.GetSSAOEnabled: Boolean; {@005ECC90}
begin
end;

procedure TXPHDR.SetFXAAEnabled(Value: Boolean); {@005ECCB4}
begin
end;

function TXPHDR.GetFXAAEnabled: Boolean; {@005ECCE0}
begin
end;

procedure TXPHDR.LoadShaderLibFromFile(const S: string); {@005ECD04}
begin
end;

procedure TXPHDR.ReloadShaderLib;
begin
  FFilterShader.LoadProgramsFromFiles;
  FGaussShader.LoadProgramsFromFiles;
  FToneMapShader.LoadProgramsFromFiles;
  FFilterShader.DestroyProgram;
  FGaussShader.DestroyProgram;
  FToneMapShader.DestroyPrograms;
end;

procedure TXPHDR.DestroyShaderLib; {@005ED85C}
begin
end;

constructor TXPHDRItem.Create; {@005ED8A4}
begin
end;

destructor TXPHDRItem.Destroy; {@005EDA6C}
begin
end;

procedure TXPHDRItem.SetupHDRSettings(Aphdr: TXPHDR; Full: Boolean); {@005EDA94}
begin
end;

procedure TXPHDRItem.SetupHDRSettings(Aphdr: TXPHDR; Value: Single; Value2: Boolean); {@005EDC80}
begin
end;

procedure TXPHDRItem.SetupHDRSettings(Aphdr: TXPHDR; K2: Single; T1: TXPHDRItem; T2, T3: Single; Full: Boolean); {@005EE0E0}
begin
end;

procedure TXPHDRItem.SetupLightSettings(LightShader: TXLightShader); {@005EF1C4}
begin
end;

procedure TXPHDRItem.SetGammaTexName(const Value: string); {@005EF1C8}
begin
end;

procedure TXPHDRItem.FromParserStruct(Values: TOSWParserStruct); {@005EF1E8}
begin
end;

procedure TXPHDRItem.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.WriteAsBoolean('Enabled', FEnabled);
    AParserStruct.WriteAsSingle('BlurOffset', FBlurOffset);
    AParserStruct.WriteAsInteger('BlurNumPasses', FBlurNumPasses);
    AParserStruct.WriteAsInteger('HDRNumPasses', FHDRNumPasses);
    AParserStruct.WriteAsSingle('ContrastBright', FContrastBright);
    AParserStruct.WriteAsSingle('ContrastSaturate', FContrastSaturate);
    AParserStruct.WriteAsSingle('ContrastContrast', FContrastContrast);
    AParserStruct.WriteAsSingle('ContrastAvgLumR', FContrastAvgLumR);
    AParserStruct.WriteAsSingle('ContrastAvgLumG', FContrastAvgLumG);
    AParserStruct.WriteAsSingle('ContrastAvgLumB', FContrastAvgLumB);
    AParserStruct.WriteAsSingle('ContrastAfterBlur', FContrastAfterBlur);
    AParserStruct.WriteAsSingle('ContrastVignetteInner', FContrastVignetteInner);
    AParserStruct.WriteAsSingle('ContrastVignetteOuter', FContrastVignetteOuter);
    AParserStruct.WriteAsSingle('ContrastVignetteAdjust', FContrastVignetteAdjust);
    AParserStruct.WriteAsSingle('TMBlurOpacity', FTMBlurOpacity);
    AParserStruct.WriteAsSingle('TMHDRIntencity', FTMHDRIntencity);
    AParserStruct.WriteAsVector('TMMulColor', FTMMulColor);
    AParserStruct.WriteAsSingle('TMBrightMax', FTMBrightMax);
    AParserStruct.WriteAsBoolean('DOFEnable', FDOFEnable);
    AParserStruct.WriteAsSingle('FocalLength', FFocalLength);
    AParserStruct.WriteAsSingle('FocalDNear', FFocalDNear);
    AParserStruct.WriteAsSingle('FocalDFar', FFocalDFar);
    AParserStruct.WriteAsBoolean('SSAOEnable', FSSAOEnable);
    AParserStruct.WriteAsSingle('SSAODepthMul', FSSAODepthMul);
    AParserStruct.WriteAsSingle('SSAODepthTolerance', FSSAODepthTolerance);
    AParserStruct.WriteAsSingle('SSAOCap', FSSAOCap);
    AParserStruct.WriteAsSingle('SSAOMultiplier', FSSAOMultiplier);
    AParserStruct.WriteAsSingle('SSAORange', FSSAORange);
    AParserStruct.WriteAsSingle('SSAOToneHDRIntMul', FSSAOToneHDRIntMul);
    AParserStruct.WriteAsAffineVector('SSAOColor', FSSAOColor);
    AParserStruct.WriteAsBoolean('FXAAEnable', FFXAAEnable);
    AParserStruct.WriteAsVector('HDRFilterColor', FHDRFilterColor);
    AParserStruct.WriteAsSingle('HDRFilterStart', FHDRFilterStart);
    AParserStruct.WriteAsSingle('HDRFilterEnd', FHDRFilterEnd);
    AParserStruct.WriteAsSingle('HDRSmoothStart', FHDRSmoothStart);
    AParserStruct.WriteAsSingle('HDRSmoothEnd', FHDRSmoothEnd);
    AParserStruct.WriteAsBoolean('ContrastEnabled', FContrastEnabled);
    AParserStruct.WriteAsBoolean('TwoSideHDREnabled', FTwoSideHDREnabled);
    AParserStruct.WriteAsInteger('SecondHDRIndex', FSecondHDRIndex);
    AParserStruct.WriteAsBoolean('GammaEnabled', FGammaEnabled);
    AParserStruct.WriteAsSingle('GammaFade', FGammaFade);
    AParserStruct.WriteAsString('GammaTexName', FGammaTexName);
  end;
end;

constructor TXPHDRCollection.Create; {@005F00F8}
begin
end;

destructor TXPHDRCollection.Destroy; {@005F0140}
begin
end;

procedure TXPHDRCollection.SetHDR(Aphdr: TXPHDR); {@005F0174}
begin
end;

procedure TXPHDRCollection.SetLightShader(ALightShader: TXLightShader); {@005F019C}
begin
end;

function TXPHDRCollection.Add: TXPHDRItem; {@005F01C0}
begin
end;

procedure TXPHDRCollection.Clear; {@005F01E4}
begin
end;

function TXPHDRCollection.Count: Integer;
begin
  Result := FItems.Count;
end;

procedure TXPHDRCollection.Delete(Index: Integer);
begin
  if Get(Index) <> nil then
  begin
    Get(Index).Free;
    FItems.Delete(Index);
    if Index = FCurrentHDRIndex then
    begin
      FCurrentHDRIndex := -1;
      ResetShaders;
    end;
  end;
end;

procedure TXPHDRCollection.ResetShaders;
begin
  CurrentHDRIndex := FCurrentHDRIndex;
end;

procedure TXPHDRCollection.UpdateShaders(Value: Single; Value2: Boolean); {@005F0248}
begin
end;

procedure TXPHDRCollection.UpdateDepthOfField(FocalLength, FocalDNear, FocalDFar: Single); {@005F02CC}
begin
end;

function TXPHDRCollection.Get(Index: Integer): TXPHDRItem; {@005F0384}
begin
end;

function TXPHDRCollection.GetIndexed(Index: Integer): TXPHDRItem;
begin
  Result := Get(Index);
end;

procedure TXPHDRCollection.SetCurrentHDRIndex(Value: Integer); {@005F03B0}
begin
end;

procedure TXPHDRCollection.LoadFromFile(const FileName: string); {@005F0400}
begin
end;

procedure TXPHDRCollection.SaveToFile(const S: string);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  Node.WriteAsInteger('CurrentHDRIndex', FCurrentHDRIndex);
  Node := Node.AddChild('Items');
  for I := 0 to Count - 1 do
    Indexed[I].ToParserStruct(Node.AddChild('*'));
  Parser.SaveToFile(S);
  Parser.Free;
end;

procedure TXPHDRCollection.SaveToBinStream(Stream: TStream); {@005F05A0}
begin
end;

procedure TXPHDRCollection.LoadFromBinStream(Stream: TStream); {@005F05B8}
begin
end;

end.
