unit XPHDRGaussShader;

interface

uses Classes, OSWState, OSWTexture, OSWContext, OSWOpenGL, OSWXOpenGL, OSWGeometry;

type
  TXBaseGaussShader = class(TOSWShader) // @size $54
  public
    FProgram: TOSWProgramHandle; // @offset $48
    FEnabled: Boolean; // @offset $4C
    FOffset: Single; // @offset $50
    constructor Create(AOwner: TComponent); override; // @addr $5BC690 @slot $2C
    destructor Destroy; override; // @addr $5BC6D4
    procedure DestroyProgram; // @addr $5BC81C
    function GetSupport: Boolean; // @addr $5BC834
    function GetEnable: Boolean; // @addr $5BC858
    procedure CreateProgram; // @addr $5BC700
    procedure DoApply(var Context: TRenderContextInfo; Sender: TObject); override; // @addr $5BC874 @slot $3C
    function DoUnApply(var Context: TRenderContextInfo): Boolean; override; // @addr $5BC8DC @slot $40
    function GenerateVP: AnsiString; virtual; abstract; // @slot $68
    function GenerateFP: AnsiString; virtual; abstract; // @slot $6C
  published
    property OSWProgram: TOSWProgramHandle read FProgram;
    property Support: Boolean read GetSupport;
    property Enable: Boolean read GetEnable write FEnabled;
    property Offset: Single read FOffset write FOffset;
    property FPProgram: AnsiString read GenerateFP;
    property VPProgram: AnsiString read GenerateVP;
  end;

  TXGaussShaderV1 = class(TXBaseGaussShader) // @size $54
  public
    function GenerateVP: AnsiString; override; // @unbound @slot $68
    function GenerateFP: AnsiString; override; // @unbound @slot $6C
  end;

  TXGaussShaderH1 = class(TXBaseGaussShader) // @size $54
  public
    function GenerateVP: AnsiString; override; // @unbound @slot $68
    function GenerateFP: AnsiString; override; // @unbound @slot $6C
  end;

  TXGaussShaderV4 = class(TXBaseGaussShader) // @size $54
  public
    function GenerateVP: AnsiString; override; // @unbound @slot $68
    function GenerateFP: AnsiString; override; // @unbound @slot $6C
  end;

  TXGaussShaderH4 = class(TXBaseGaussShader) // @size $54
  public
    function GenerateVP: AnsiString; override; // @unbound @slot $68
    function GenerateFP: AnsiString; override; // @unbound @slot $6C
  end;

  TXPHDRGaussShader = class(TXBaseGaussShader) // @size $64
  public
    FVertexFile: AnsiString; // @offset $54
    FFragmentFile: AnsiString; // @offset $58
    FVertexSource: AnsiString; // @offset $5C
    FFragmentSource: AnsiString; // @offset $60
    constructor Create(AOwner: TComponent); override; // @addr $5BCF08 @slot $2C
    function GenerateVP: AnsiString; override; // @addr $5BC8EC @slot $68
    function GenerateFP: AnsiString; override; // @addr $5BCC88 @slot $6C
    procedure LoadProgramsFromFiles; // @addr $5BCF60
  end;

implementation

uses OSWUtils, OSWARBProgram;

const
  DefaultVertex =
    'uniform float offset;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=vec4(gl_MultiTexCoord0.x+offset, gl_MultiTexCoord0.y+offset, gl_MultiTex' + 'Coord0.zw);'#13#10 +
    '   gl_TexCoord[1]=vec4(gl_MultiTexCoord0.x+offset, gl_MultiTexCoord0.y-offset, gl_MultiTex' + 'Coord0.zw);'#13#10 +
    '   gl_TexCoord[2]=vec4(gl_MultiTexCoord0.x-offset, gl_MultiTexCoord0.y+offset, gl_MultiTex' + 'Coord0.zw);'#13#10 +
    '   gl_TexCoord[3]=vec4(gl_MultiTexCoord0.x-offset, gl_MultiTexCoord0.y-offset, gl_MultiTex' + 'Coord0.zw);'#13#10 +
    '   gl_TexCoord[4]=vec4(gl_MultiTexCoord0.x+offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.' + 'zw);'#13#10 +
    '   gl_TexCoord[5]=vec4(gl_MultiTexCoord0.x-offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.' + 'zw);'#13#10 +
    '   gl_TexCoord[6]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y+offset, gl_MultiTexCoord0.' + 'zw);'#13#10 +
    '   gl_TexCoord[7]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y-offset, gl_MultiTexCoord0.' + 'zw);'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  DefaultFragment =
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

  VerticalVertex =
    'uniform float offset;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y+3.0*offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[1]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y+2.0*offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[2]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y+1.0*offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[3]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y+0.0*offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[4]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y-1.0*offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[5]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y-2.0*offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[6]=vec4(gl_MultiTexCoord0.x, gl_MultiTexCoord0.y-3.0*offset, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  Vertical1Fragment =
    'uniform sampler2D texUnit0;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 tex0=texture2D(texUnit0, gl_TexCoord[0].xy)*1.0 /32.0;'#13#10 +
    '   vec4 tex1=texture2D(texUnit0, gl_TexCoord[1].xy)*5.0 /32.0;'#13#10 +
    '   vec4 tex2=texture2D(texUnit0, gl_TexCoord[2].xy)*15.0/32.0;'#13#10 +
    '   vec4 tex3=texture2D(texUnit0, gl_TexCoord[3].xy)*22.0/32.0;'#13#10 +
    '   vec4 tex4=texture2D(texUnit0, gl_TexCoord[4].xy)*15.0/32.0;'#13#10 +
    '   vec4 tex5=texture2D(texUnit0, gl_TexCoord[5].xy)*5.0 /32.0;'#13#10 +
    '   vec4 tex6=texture2D(texUnit0, gl_TexCoord[6].xy)*1.0 /32.0;'#13#10 +
    '   vec3 color=vec3(tex0+tex1+tex2+tex3+tex4+tex5+tex6);'#13#10 +
    '   gl_FragColor=vec4(color.rgb, 1.0);'#13#10 +
    '}';

  Horizontal1Vertex =
    'uniform float offset;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=vec4(gl_MultiTexCoord0.x +3.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[1]=vec4(gl_MultiTexCoord0.x +2.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[2]=vec4(gl_MultiTexCoord0.x +1.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[3]=vec4(gl_MultiTexCoord0.x +0.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[4]=vec4(gl_MultiTexCoord0.x -1.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[5]=vec4(gl_MultiTexCoord0.x -2.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[6]=vec4(gl_MultiTexCoord0.x -3.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

  Horizontal1Fragment =
    'uniform sampler2D texUnit0;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 tex0=texture2D(texUnit0, gl_TexCoord[0].xy)*1.0 /32.0;'#13#10 +
    '   vec4 tex1=texture2D(texUnit0, gl_TexCoord[1].xy)*5.0 /32.0;'#13#10 +
    '   vec4 tex2=texture2D(texUnit0, gl_TexCoord[2].xy)*15.0/32.0;'#13#10 +
    '   vec4 tex3=texture2D(texUnit0, gl_TexCoord[3].xy)*22.0/32.0;'#13#10 +
    '   vec4 tex4=texture2D(texUnit0, gl_TexCoord[4].xy)*15.0/32.0;'#13#10 +
    '   vec4 tex5=texture2D(texUnit0, gl_TexCoord[5].xy)*5.0 /32.0;'#13#10 +
    '   vec4 tex6=texture2D(texUnit0, gl_TexCoord[6].xy)*1.0 /32.0;'#13#10 +
    '   vec3 color=vec3(tex0+tex1+tex2+tex3+tex4+tex5+tex6);'#13#10 +
    '   gl_FragColor=vec4(color.rgb*0.5, 1.0);'#13#10 +
    '}';

  Gauss4Fragment =
    'uniform sampler2D texUnit0;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   vec4 tex0=texture2D(texUnit0, gl_TexCoord[0].xy)*1.0/32.0;'#13#10 +
    '   vec4 tex1=texture2D(texUnit0, gl_TexCoord[1].xy)*2.0/32.0;'#13#10 +
    '   vec4 tex2=texture2D(texUnit0, gl_TexCoord[2].xy)*4.0/32.0;'#13#10 +
    '   vec4 tex3=texture2D(texUnit0, gl_TexCoord[3].xy)*4.0/32.0;'#13#10 +
    '   vec4 tex4=texture2D(texUnit0, gl_TexCoord[4].xy)*4.0/32.0;'#13#10 +
    '   vec4 tex5=texture2D(texUnit0, gl_TexCoord[5].xy)*2.0/32.0;'#13#10 +
    '   vec4 tex6=texture2D(texUnit0, gl_TexCoord[6].xy)*1.0/32.0;'#13#10 +
    '   vec3 color=vec3(tex0+tex1+tex2+tex3+tex4+tex5+tex6);'#13#10 +
    '   gl_FragColor=vec4(color.rgb*0.5, 1.0);'#13#10 +
    '}';

  Horizontal4Vertex =
    'uniform float offset;'#13#10 +
    'void main()'#13#10 +
    '{'#13#10 +
    '   gl_TexCoord[0]=vec4(gl_MultiTexCoord0.x+3.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[1]=vec4(gl_MultiTexCoord0.x+2.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[2]=vec4(gl_MultiTexCoord0.x+1.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[3]=vec4(gl_MultiTexCoord0.x+0.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[4]=vec4(gl_MultiTexCoord0.x-1.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[5]=vec4(gl_MultiTexCoord0.x-2.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_TexCoord[6]=vec4(gl_MultiTexCoord0.x-3.0*offset, gl_MultiTexCoord0.y, gl_MultiTexCoord0.zw);'#13#10 +
    '   gl_Position=ftransform();'#13#10 +
    '}';

{ @routine $5BC690 TXBaseGaussShader_Create }
constructor TXBaseGaussShader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FShaderStyle := ssReplace;
  FEnabled := True;
  FOffset := 0.0039;
end;
{ @end $5BC690 }

{ @routine $5BC6D4 TXBaseGaussShader_Destroy }
destructor TXBaseGaussShader.Destroy;
begin
  DestroyProgram;
  inherited Destroy;
end;
{ @end $5BC6D4 }

{ @routine $5BC700 TXBaseGaussShader_CreateProgram }
procedure TXBaseGaussShader.CreateProgram;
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
{ @end $5BC700 }

{ @routine $5BC81C TXBaseGaussShader_DestroyProgram }
procedure TXBaseGaussShader.DestroyProgram;
begin
  if Assigned(FProgram) then FProgram.Destroy;
  FProgram := nil;
end;
{ @end $5BC81C }

{ @routine $5BC834 TXBaseGaussShader_GetSupport }
function TXBaseGaussShader.GetSupport: Boolean;
begin
  Result := GL_ARB_shader_objects and GL_ARB_fragment_shader and GL_ARB_vertex_shader;
end;
{ @end $5BC834 }

{ @routine $5BC858 TXBaseGaussShader_GetEnable }
function TXBaseGaussShader.GetEnable: Boolean;
begin
  Result := GetSupport and FEnabled;
end;
{ @end $5BC858 }

{ @routine $5BC874 TXBaseGaussShader_DoApply }
procedure TXBaseGaussShader.DoApply(var Context: TRenderContextInfo; Sender: TObject);
begin
  if GetEnable then
  begin
    if FProgram = nil then CreateProgram;
    FProgram.UseProgramObject;
    FProgram.SetUniform1i('texUnit0', 0);
    FProgram.SetUniform1f('offset', FOffset);
  end;
end;
{ @end $5BC874 }

{ @routine $5BC8DC TXBaseGaussShader_DoUnApply }
function TXBaseGaussShader.DoUnApply(var Context: TRenderContextInfo): Boolean;
begin
  Result := False;
  FProgram.EndUseProgramObject;
end;
{ @end $5BC8DC }

{ @routine $5BC8EC TXPHDRGaussShader_GenerateVP }
function TXPHDRGaussShader.GenerateVP: AnsiString;
begin
  if Length(FVertexSource) > 0 then
    Result := FVertexSource
  else
    Result := DefaultVertex;
end;
{ @end $5BC8EC }

{ @routine $5BCC88 TXPHDRGaussShader_GenerateFP }
function TXPHDRGaussShader.GenerateFP: AnsiString;
begin
  if Length(FFragmentSource) > 0 then
    Result := FFragmentSource
  else
    Result := DefaultFragment;
end;
{ @end $5BCC88 }

{ @routine $5BCF08 TXPHDRGaussShader_Create }
constructor TXPHDRGaussShader.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FVertexFile := '';
  FFragmentFile := '';
  FVertexSource := '';
  FFragmentSource := '';
end;
{ @end $5BCF08 }

{ @routine $5BCF60 TXPHDRGaussShader_LoadProgramsFromFiles }
procedure TXPHDRGaussShader.LoadProgramsFromFiles;
begin
  FVertexSource := LoadStringFromFile(FVertexFile);
  FFragmentSource := LoadStringFromFile(FFragmentFile);
end;
{ @end $5BCF60 }

function TXGaussShaderV1.GenerateVP: AnsiString;
begin
  Result := VerticalVertex;
end;

function TXGaussShaderV1.GenerateFP: AnsiString;
begin
  Result := Vertical1Fragment;
end;

function TXGaussShaderH1.GenerateVP: AnsiString;
begin
  Result := Horizontal1Vertex;
end;

function TXGaussShaderH1.GenerateFP: AnsiString;
begin
  Result := Horizontal1Fragment;
end;

function TXGaussShaderV4.GenerateVP: AnsiString;
begin
  Result := VerticalVertex;
end;

function TXGaussShaderV4.GenerateFP: AnsiString;
begin
  Result := Gauss4Fragment;
end;

function TXGaussShaderH4.GenerateVP: AnsiString;
begin
  Result := Horizontal4Vertex;
end;

function TXGaussShaderH4.GenerateFP: AnsiString;
begin
  Result := Gauss4Fragment;
end;

// @unit-initialization $5BCFFC
// @unit-finalization $5BCFCC
initialization
end.
