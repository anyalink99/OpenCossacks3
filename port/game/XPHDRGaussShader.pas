unit XPHDRGaussShader;
{$I oc3.inc}

{ The HDR blur shader of the native unit XPHDRGaussShader (RTTI unit name): TXBaseGaussShader (VMT 0x5BC3D8, parent
  OSWTexture.TOSWShader, InstanceSize 0x54) and TXPHDRGaussShader (VMT 0x5BC5B0, InstanceSize 0x64). Bodies from the
  disassembly of decomp/game-g/cossacks.exe (the built-in GLSL sources are the image's string literals). Published
  names and getters from the RTTI (OSWProgram, Support, Enable, Offset, FPProgram = slot $6C, VPProgram = slot $68). }

interface

uses
  Classes, OSWVectorTypes, OSWContext, OSWTexture;

type
  TXBaseGaussShader = class(TOSWShader)
  public
    FOSWProgram: TOSWProgramHandle;              { 48 }
    FEnable: Boolean;                            { 4C }
    FBlurOffset: Single;                         { 50 published as Offset }
    function GetSupport: Boolean;                { 0x5BC834 }
    function GetEnable: Boolean;                 { 0x5BC858 }
    function GetVPProgram: String; virtual; abstract;            { VMT +$68 }
    function GetFPProgram: String; virtual; abstract;            { VMT +$6C }
    constructor Create(AOwner: TComponent); override;            { 0x5BC690 }
    destructor Destroy; override;                                { 0x5BC6D4 }
    procedure DoApply(var rci: TRenderContextInfo; Sender: TObject); override;      { slot 15, 0x5BC874 }
    function DoUnApply(var rci: TRenderContextInfo): Boolean; override;            { slot 16, 0x5BC8DC }
    procedure Sub_005BC700;                      { build the program }
    procedure Sub_005BC81C;                      { free the program }
  published
    property OSWProgram: TOSWProgramHandle read FOSWProgram;
    property Support: Boolean read GetSupport;
    property Enable: Boolean read GetEnable write FEnable;
    property Offset: Single read FBlurOffset write FBlurOffset;
    property FPProgram: String read GetFPProgram;
    property VPProgram: String read GetVPProgram;
  end;

  TXPHDRGaussShader = class(TXBaseGaussShader)
  public
    FFileVP: String;                             { 54 }
    FFileFP: String;                             { 58 }
    FVPSource: String;                           { 5C }
    FFPSource: String;                           { 60 }
    constructor Create(AOwner: TComponent); override;            { 0x5BCF08 }
    function GetVPProgram: String; override;                     { 0x5BC8EC }
    function GetFPProgram: String; override;                     { 0x5BCC88 }
    procedure Sub_005BCF60;                      { reload the sources from FileVP / FileFP }
  end;

implementation

uses
  OSWOpenGL, OSWUtils;

const
  GaussVP: String =
'uniform float offset;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=vec4(gl_MultiTexCoord0.x+offset, gl_MultiTexCoord0.y+offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[1]=vec4(gl_MultiTexCoord0.x+offset, gl_MultiTexCoord0.y-offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[2]=vec4(gl_MultiTexCoord0.x-offset, gl_MultiTexCoord0.y+offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[3]=vec4(gl_MultiTexCoord0.x-offset, gl_MultiTexCoord0.y-offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[4]=vec4(gl_MultiTexCoord0.x+offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[5]=vec4(gl_MultiTexCoord0.x-offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[6]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y+offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[7]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y-offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  GaussFP: String =
    'uniform sampler2D texUnit0;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 tex0=texture2D(texUnit0, gl_TexCoord[0].xy);'#13#10 +
    '   vec4 tex1=texture2D(texUnit0, gl_TexCoord[1].xy);'#13#10 +
    '   vec4 tex2=texture2D(texUnit0, gl_TexCoord[2].xy);'#13#10 +
    '   vec4 tex3=texture2D(texUnit0, gl_TexCoord[3].xy);'#13#10 +
    '   vec4 tex4=texture2D(texUnit0, gl_TexCoord[4].xy);'#13#10 +
    '   vec4 tex5=texture2D(texUnit0, gl_TexCoord[5].xy);'#13#10 +
    '   vec4 tex6=texture2D(texUnit0, gl_TexCoord[6].xy);'#13#10 +
    '   vec4 tex7=texture2D(texUnit0, gl_TexCoord[7].xy);'#13#10 +
    '   vec3 color=vec3(tex0+tex1+tex2+tex3+tex4+tex5+tex6+tex7)/8.0;'#13#10 +
    '   gl_FragColor=vec4(color.rgb, 1.0);'#13#10 +
    '}';

{ 0x5BC690 }
constructor TXBaseGaussShader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FShaderStyle := ssReplace;
  FEnable := True;
  PCardinal(@FBlurOffset)^ := $3B7F9724;      { 0.0039 }
end;

{ 0x5BC6D4 }
destructor TXBaseGaussShader.Destroy;
begin
  Sub_005BC81C;
  inherited Destroy;
end;

{ 0x5BC700 }
procedure TXBaseGaussShader.Sub_005BC700;
var
  Failed: Boolean;
  S: String;
begin
  if FOSWProgram <> nil then
    Exit;
  FOSWProgram := TOSWProgramHandle.CreateAndAllocate(True);
  Failed := False;
  try
    S := GetVPProgram;
    FOSWProgram.Sub_004C0C9C(TOSWVertexShaderHandle, S, False);
  except
    Failed := True;
  end;
  try
    if not Failed then
    begin
      S := GetFPProgram;
      FOSWProgram.Sub_004C0C9C(TOSWFragmentShaderHandle, S, False);
    end;
  except
    Failed := True;
  end;
  if not FOSWProgram.Sub_004C0EB4 or not FOSWProgram.Sub_004C0EE8 or Failed then
    ClearGLError;
end;

{ 0x5BC81C }
procedure TXBaseGaussShader.Sub_005BC81C;
begin
  if FOSWProgram <> nil then
    FOSWProgram.Destroy;
  FOSWProgram := nil;
end;

{ 0x5BC834 }
function TXBaseGaussShader.GetSupport: Boolean;
begin
  Result := GL_ARB_shader_objects and GL_ARB_fragment_shader and GL_ARB_vertex_shader;
end;

{ 0x5BC858 }
function TXBaseGaussShader.GetEnable: Boolean;
begin
  Result := GetSupport and FEnable;
end;

{ 0x5BC874: slot 15 }
procedure TXBaseGaussShader.DoApply(var rci: TRenderContextInfo; Sender: TObject);
begin
  if not GetEnable then
    Exit;
  if FOSWProgram = nil then
    Sub_005BC700;
  FOSWProgram.Sub_004C0F5C;
  FOSWProgram.Sub_004C0FB8('texUnit0', 0);
  FOSWProgram.Sub_004C0F90('offset', FBlurOffset);
end;

{ 0x5BC8DC: slot 16 }
function TXBaseGaussShader.DoUnApply(var rci: TRenderContextInfo): Boolean;
begin
  Result := False;
  FOSWProgram.Sub_004C0F6C;
end;

{ 0x5BCF08 }
constructor TXPHDRGaussShader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFileVP := '';
  FFileFP := '';
  FVPSource := '';
  FFPSource := '';
end;

{ 0x5BC8EC }
function TXPHDRGaussShader.GetVPProgram: String;
begin
  if Length(FVPSource) > 0 then
    Result := FVPSource
  else
    Result := GaussVP;
end;

{ 0x5BCC88 }
function TXPHDRGaussShader.GetFPProgram: String;
begin
  if Length(FFPSource) > 0 then
    Result := FFPSource
  else
    Result := GaussFP;
end;

{ 0x5BCF60 }
procedure TXPHDRGaussShader.Sub_005BCF60;
begin
  FVPSource := OSWUtils.Sub_0089A764(FFileVP);
  FFPSource := OSWUtils.Sub_0089A764(FFileFP);
end;

initialization
  { 0x5BCFFC: unit init counter only }

finalization
  { 0x5BCFCC: nothing }

end.
