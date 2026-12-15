unit XPHDRFilterShader;

interface

uses OSWVectorTypes, Classes, OSWState, OSWTexture, OSWContext, OSWOpenGL, OSWXOpenGL, OSWGeometry;

type
  TXPHDRFilterShader = class(TOSWShader) // @size $80
  public
    FProgram: TOSWProgramHandle; // @offset $48
    FEnabled: Boolean; // @offset $4C
    FFilterColor: TVector4f; // @offset $50
    FFilterStart: Single; // @offset $60
    FFilterEnd: Single; // @offset $64
    FSmoothStart: Single; // @offset $68
    FSmoothEnd: Single; // @offset $6C
    FVertexFile: AnsiString; // @offset $70
    FFragmentFile: AnsiString; // @offset $74
    FVertexSource: AnsiString; // @offset $78
    FFragmentSource: AnsiString; // @offset $7C
    constructor Create(AOwner: TComponent); override; // @addr $5BD1D8 @slot $2C
    destructor Destroy; override; // @addr $5BD280
    procedure DestroyProgram; // @addr $5BD688
    function GetSupport: Boolean; // @addr $5BD6A0
    function GetEnable: Boolean; // @addr $5BD6C4
    procedure CreateProgram; // @addr $5BD56C
    procedure DoApply(var Context: TRenderContextInfo; Sender: TObject); override; // @addr $5BD6E0 @slot $3C
    function DoUnApply(var Context: TRenderContextInfo): Boolean; override; // @addr $5BD7DC @slot $40
    function GenerateVP: AnsiString; // @addr $5BD2AC
    function GenerateFP: AnsiString; // @addr $5BD33C
    procedure LoadProgramsFromFiles; // @addr $5BD7EC
  published
    property Enable: Boolean read GetEnable write FEnabled;
    property Support: Boolean read GetSupport;
    property OSWProgram: TOSWProgramHandle read FProgram;
    property FileVP: AnsiString read FVertexFile write FVertexFile;
    property FileFP: AnsiString read FFragmentFile write FFragmentFile;
  end;

implementation

uses OSWUtils;

const
  DefaultVertex =
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=gl_MultiTexCoord0;'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  DefaultFragment =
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

{ @routine $5BD1D8 TXPHDRFilterShader_Create }
constructor TXPHDRFilterShader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FShaderStyle := ssReplace;
  FEnabled := True;
  FFilterColor := VectorMake(0.125, 0, 1, 1);
  FFilterStart := 0;
  FFilterEnd := 1;
  FSmoothStart := 0.5;
  FSmoothEnd := 1;
  FVertexFile := '';
  FFragmentFile := '';
  FVertexSource := '';
  FFragmentSource := '';
end;
{ @end $5BD1D8 }

{ @routine $5BD280 TXPHDRFilterShader_Destroy }
destructor TXPHDRFilterShader.Destroy;
begin
  DestroyProgram;
  inherited Destroy;
end;
{ @end $5BD280 }

{ @routine $5BD2AC TXPHDRFilterShader_GenerateVP }
function TXPHDRFilterShader.GenerateVP: AnsiString;
begin
  if Length(FVertexSource) > 0 then
    Result := FVertexSource
  else
    Result := DefaultVertex;
end;
{ @end $5BD2AC }

{ @routine $5BD33C TXPHDRFilterShader_GenerateFP }
function TXPHDRFilterShader.GenerateFP: AnsiString;
begin
  if Length(FFragmentSource) > 0 then
    Result := FFragmentSource
  else
    Result := DefaultFragment;
end;
{ @end $5BD33C }

{ @routine $5BD56C TXPHDRFilterShader_CreateProgram }
procedure TXPHDRFilterShader.CreateProgram;
var
  Failed: Boolean;
begin
  if FProgram = nil then
  begin
    FProgram := TOSWProgramHandle.CreateAndAllocate(True);
    Failed := False;
    try
      FProgram.AddShader(TOSWVertexShaderHandle, GenerateVP, False);
    except
      Failed := True;
    end;
    try
      if not Failed then
        FProgram.AddShader(TOSWFragmentShaderHandle, GenerateFP, False);
    except
      Failed := True;
    end;
    if not FProgram.LinkProgram or not FProgram.ValidateProgram or Failed then ClearGLError;
  end;
end;
{ @end $5BD56C }

{ @routine $5BD688 TXPHDRFilterShader_DestroyProgram }
procedure TXPHDRFilterShader.DestroyProgram;
begin
  if Assigned(FProgram) then FProgram.Destroy;
  FProgram := nil;
end;
{ @end $5BD688 }

{ @routine $5BD6A0 TXPHDRFilterShader_GetSupport }
function TXPHDRFilterShader.GetSupport: Boolean;
begin
  Result := GL_ARB_shader_objects and GL_ARB_fragment_shader and GL_ARB_vertex_shader;
end;
{ @end $5BD6A0 }

{ @routine $5BD6C4 TXPHDRFilterShader_GetEnable }
function TXPHDRFilterShader.GetEnable: Boolean;
begin
  Result := GetSupport and FEnabled;
end;
{ @end $5BD6C4 }

{ @routine $5BD6E0 TXPHDRFilterShader_DoApply }
procedure TXPHDRFilterShader.DoApply(var Context: TRenderContextInfo; Sender: TObject);
begin
  if GetEnable then
  begin
    if FProgram = nil then CreateProgram;
    FProgram.UseProgramObject;
    FProgram.SetUniform1i('texUnit0', 0);
    FProgram.SetUniform4f('filterColor', FFilterColor);
    FProgram.SetUniform1f('filterStart', FFilterStart);
    FProgram.SetUniform1f('filterEnd', FFilterEnd);
    FProgram.SetUniform1f('smoothStart', FSmoothStart);
    FProgram.SetUniform1f('smoothEnd', FSmoothEnd);
  end;
end;
{ @end $5BD6E0 }

{ @routine $5BD7DC TXPHDRFilterShader_DoUnApply }
function TXPHDRFilterShader.DoUnApply(var Context: TRenderContextInfo): Boolean;
begin
  Result := False;
  FProgram.EndUseProgramObject;
end;
{ @end $5BD7DC }

{ @routine $5BD7EC TXPHDRFilterShader_LoadProgramsFromFiles }
procedure TXPHDRFilterShader.LoadProgramsFromFiles;
begin
  FVertexSource := LoadStringFromFile(FVertexFile);
  FFragmentSource := LoadStringFromFile(FFragmentFile);
end;
{ @end $5BD7EC }

// @unit-initialization $5BD888
// @unit-finalization $5BD858
initialization
end.
