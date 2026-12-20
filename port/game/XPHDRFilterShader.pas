unit XPHDRFilterShader;
{$I oc3.inc}

{ The post-processing filter shader of the native unit XPHDRFilterShader (RTTI unit name): TXPHDRFilterShader
  (VMT 0x5BD050, parent OSWTexture.TOSWShader, InstanceSize 0x80). Ported from this repository's decomp/ recovery
  and the disassembly of decomp/game-g/cossacks.exe (the built-in GLSL sources are the image's string literals).
  Published names from the RTTI (Enable, Support, OSWProgram, FileVP, FileFP); other field names descriptive.
  TOSWShader slots 15/16 are abstract there (DoApply / DoUnApply, see the needs file). }

interface

uses
  Classes, OSWVectorTypes, OSWContext, OSWTexture;

type
  TXPHDRFilterShader = class(TOSWShader)
  private
    FOSWProgram: TOSWProgramHandle;              { 48 }
    FEnable: Boolean;                            { 4C }
    FFilterColor: TVector;                       { 50 }
    FFilterStart: Single;                        { 60 }
    FFilterEnd: Single;                          { 64 }
    FSmoothStart: Single;                        { 68 }
    FSmoothEnd: Single;                          { 6C }
    FFileVP: String;                             { 70 }
    FFileFP: String;                             { 74 }
    FVPSource: String;                           { 78 }
    FFPSource: String;                           { 7C }
    function GetSupport: Boolean;
    function GetEnable: Boolean;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure DoApply(var rci: TRenderContextInfo; Sender: TObject); override;      { slot 15 }
    function DoUnApply(var rci: TRenderContextInfo): Boolean; override;            { slot 16 }
    procedure Sub_005BD2AC(var Source: String);  { vertex program source }
    procedure Sub_005BD33C(var Source: String);  { fragment program source }
    procedure Sub_005BD56C;                      { build the program }
    procedure Sub_005BD688;                      { free the program }
    procedure Sub_005BD7EC;                      { reload the sources from FileVP / FileFP }
    property FilterColor: TVector read FFilterColor write FFilterColor;
    property FilterStart: Single read FFilterStart write FFilterStart;
    property FilterEnd: Single read FFilterEnd write FFilterEnd;
    property SmoothStart: Single read FSmoothStart write FSmoothStart;
    property SmoothEnd: Single read FSmoothEnd write FSmoothEnd;
  published
    property Enable: Boolean read GetEnable write FEnable;
    property Support: Boolean read GetSupport;
    property OSWProgram: TOSWProgramHandle read FOSWProgram;
    property FileVP: String read FFileVP write FFileVP;
    property FileFP: String read FFileFP write FFileFP;
  end;

implementation

uses
  OSWOpenGL, OSWUtils;

const
  FilterVP: String =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  FilterFP: String =
    'uniform sampler2D texUnit0;'#13#10 +
    'uniform vec4 filterColor;'#13#10 +
    'uniform float filterStart;'#13#10 +
    'uniform float filterEnd;'#13#10 +
    'uniform float smoothStart;'#13#10 +
    'uniform float smoothEnd;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 color=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   float c=(color.r*filterColor.r+color.g*filterColor.g+color.b*filterColor.b);'#13#10 +
    '   color.xyz*=1.0-smoothstep(filterStart, filterEnd, c);'#13#10 +
    '   c=(color.r+color.g+color.b);'#13#10 +
    '   color.xyz*=smoothstep(smoothStart, smoothEnd, c);'#13#10 +
    '   gl_FragColor=vec4(color.xyz, 1.0);'#13#10 +
    '}';

{ 0x4A21E8 (OSWGeometry vector constructor), local copy }
function VectorMake4(X, Y, Z, W: Single): TVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
  Result[3] := W;
end;

{ 0x5BD1D8 }
constructor TXPHDRFilterShader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FShaderStyle := ssReplace;
  FEnable := True;
  FFilterColor := VectorMake4(0.125, 0, 1, 1);
  FFilterStart := 0;
  FFilterEnd := 1;
  FSmoothStart := 0.5;
  FSmoothEnd := 1;
  FFileVP := '';
  FFileFP := '';
  FVPSource := '';
  FFPSource := '';
end;

{ 0x5BD280 }
destructor TXPHDRFilterShader.Destroy;
begin
  Sub_005BD688;
  inherited Destroy;
end;

{ 0x5BD2AC }
procedure TXPHDRFilterShader.Sub_005BD2AC(var Source: String);
begin
  if Length(FVPSource) > 0 then
    Source := FVPSource
  else
    Source := FilterVP;
end;

{ 0x5BD33C }
procedure TXPHDRFilterShader.Sub_005BD33C(var Source: String);
begin
  if Length(FFPSource) > 0 then
    Source := FFPSource
  else
    Source := FilterFP;
end;

{ 0x5BD56C }
procedure TXPHDRFilterShader.Sub_005BD56C;
var
  Failed: Boolean;
  S: String;
begin
  if FOSWProgram <> nil then
    Exit;
  FOSWProgram := TOSWProgramHandle.CreateAndAllocate(True);
  Failed := False;
  try
    Sub_005BD2AC(S);
    FOSWProgram.Sub_004C0C9C(TOSWVertexShaderHandle, S, False);
  except
    Failed := True;
  end;
  try
    if not Failed then
    begin
      Sub_005BD33C(S);
      FOSWProgram.Sub_004C0C9C(TOSWFragmentShaderHandle, S, False);
    end;
  except
    Failed := True;
  end;
  if not FOSWProgram.Sub_004C0EB4 or not FOSWProgram.Sub_004C0EE8 or Failed then
    ClearGLError;
end;

{ 0x5BD688 }
procedure TXPHDRFilterShader.Sub_005BD688;
begin
  if FOSWProgram <> nil then
    FOSWProgram.Destroy;
  FOSWProgram := nil;
end;

{ 0x5BD6A0 }
function TXPHDRFilterShader.GetSupport: Boolean;
begin
  Result := GL_ARB_shader_objects and GL_ARB_fragment_shader and GL_ARB_vertex_shader;
end;

{ 0x5BD6C4 }
function TXPHDRFilterShader.GetEnable: Boolean;
begin
  Result := GetSupport and FEnable;
end;

{ 0x5BD6E0: slot 15 }
procedure TXPHDRFilterShader.DoApply(var rci: TRenderContextInfo; Sender: TObject);
begin
  if not GetEnable then
    Exit;
  if FOSWProgram = nil then
    Sub_005BD56C;
  FOSWProgram.Sub_004C0F5C;
  FOSWProgram.Sub_004C0FB8('texUnit0', 0);
  FOSWProgram.Sub_004C102C('filterColor', FFilterColor);
  FOSWProgram.Sub_004C0F90('filterStart', FFilterStart);
  FOSWProgram.Sub_004C0F90('filterEnd', FFilterEnd);
  FOSWProgram.Sub_004C0F90('smoothStart', FSmoothStart);
  FOSWProgram.Sub_004C0F90('smoothEnd', FSmoothEnd);
end;

{ 0x5BD7DC: slot 16 }
function TXPHDRFilterShader.DoUnApply(var rci: TRenderContextInfo): Boolean;
begin
  Result := False;
  FOSWProgram.Sub_004C0F6C;
end;

{ 0x5BD7EC }
procedure TXPHDRFilterShader.Sub_005BD7EC;
begin
  FVPSource := OSWUtils.Sub_0089A764(FFileVP);
  FFPSource := OSWUtils.Sub_0089A764(FFileFP);
end;

initialization
  { 0x5BD888: unit init counter only }

finalization
  { 0x5BD858: nothing }

end.
