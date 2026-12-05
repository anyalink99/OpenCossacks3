unit GB008EC7A8_OUT5;
{ frmConfig GPU test (0x8EC7A8): renders TestQuadCount quad pairs per frame into a hidden
  1024x768 form for TestTime seconds, with or without the GLSL test program, reports the
  progress and returns the number of triangles drawn per second. Called twice by the
  configuration form (0x8EA5E8): without and with shaders. }
interface
uses Windows, Classes, Controls, Forms, GC008EC7A8_OUT5;
type
  TOSWProgressEvent = procedure(Sender: TObject; Progress: Single) of object;
  { GLScene's colour depth and depth precision settings (GLScene.pas) }
  TGLColorDepth = (cdDefault, cd8bits, cd16bits, cd24bits, cdFloat64bits, cdFloat128bits);
  TGLDepthPrecision = (dpDefault, dp16bits, dp24bits, dp32bits);

const
  { GLScene's tables (GLScene.pas, names, types and values); GLScene declares them local to
    TGLSceneBuffer.SetupRCOptions, which this routine follows. Declared at unit level here so that the
    compile publishes them; values, type and placement proved by the compile. The test context takes
    the default entries. }
  cColorDepthToColorBits: array[cdDefault..cdFloat128bits] of Integer = (24, 8, 16, 24, 64, 128);
  cDepthPrecisionToDepthBits: array[dpDefault..dp32bits] of Integer = (24, 16, 24, 32);

var
  dep_008FB9BC: Integer;   // TestQuadCount (1000)
  dep_008FB9C0: Single;    // TestTime (5.0 s)

function TestRendering(Sender: TObject; UseShaders: Boolean; OnProgress: TOSWProgressEvent): Integer;

procedure dep_004AFC5C(x, y, width, height: Integer); stdcall;              // glViewport
procedure dep_004AFD74(mode: Cardinal); stdcall;                             // glMatrixMode
procedure dep_004AFD4C; stdcall;                                             // glLoadIdentity
procedure dep_004AFED4(fovy, aspect, zNear, zFar: Double); stdcall;          // gluPerspective
procedure dep_004AFB24(red, green, blue, alpha: Single); stdcall;            // glClearColor
procedure dep_004AFB2C(depth: Double); stdcall;                              // glClearDepth
procedure dep_004AFB5C(func: Cardinal); stdcall;                             // glDepthFunc
procedure dep_004AFB14(sfactor, dfactor: Cardinal); stdcall;                 // glBlendFunc
procedure dep_004AFDF4(mode: Cardinal); stdcall;                             // glShadeModel
procedure dep_004AFB1C(mask: Cardinal); stdcall;                             // glClear
procedure dep_004AFE6C(x, y, z: Double); stdcall;                            // glTranslated
procedure dep_004AFC6C(mode: Cardinal); stdcall;                             // glBegin
procedure dep_004AFCD4; stdcall;                                             // glEnd
procedure dep_004AFD8C(nx, ny, nz: Single); stdcall;                         // glNormal3f
procedure dep_004AFE94(x, y, z: Single); stdcall;                            // glVertex3f
function dep_004087B4(hWnd: HWND; var lpPaint: TPaintStruct): HDC; stdcall; // BeginPaint
function dep_00408944(hWnd: HWND; const lpPaint: TPaintStruct): BOOL; stdcall; // EndPaint
function dep_004089EC(hWnd: HWND): HDC; stdcall;                             // GetDC
function dep_00408784(DC: HDC): BOOL; stdcall;                               // SwapBuffers

implementation

procedure dep_004AFC5C(x, y, width, height: Integer); stdcall; begin end;
procedure dep_004AFD74(mode: Cardinal); stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFED4(fovy, aspect, zNear, zFar: Double); stdcall; begin end;
procedure dep_004AFB24(red, green, blue, alpha: Single); stdcall; begin end;
procedure dep_004AFB2C(depth: Double); stdcall; begin end;
procedure dep_004AFB5C(func: Cardinal); stdcall; begin end;
procedure dep_004AFB14(sfactor, dfactor: Cardinal); stdcall; begin end;
procedure dep_004AFDF4(mode: Cardinal); stdcall; begin end;
procedure dep_004AFB1C(mask: Cardinal); stdcall; begin end;
procedure dep_004AFE6C(x, y, z: Double); stdcall; begin end;
procedure dep_004AFC6C(mode: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFD8C(nx, ny, nz: Single); stdcall; begin end;
procedure dep_004AFE94(x, y, z: Single); stdcall; begin end;
function dep_004087B4(hWnd: HWND; var lpPaint: TPaintStruct): HDC; stdcall; begin Result := 0; end;
function dep_00408944(hWnd: HWND; const lpPaint: TPaintStruct): BOOL; stdcall; begin Result := False; end;
function dep_004089EC(hWnd: HWND): HDC; stdcall; begin Result := 0; end;
function dep_00408784(DC: HDC): BOOL; stdcall; begin Result := False; end;

function TestRendering(Sender: TObject; UseShaders: Boolean; OnProgress: TOSWProgressEvent): Integer;
var
  ShaderProgram: TOSWProgramHandle;
  VertexSource, FragmentSource: string;
  StartTime, CurrentTime, Frequency: Int64;
  Frames: Integer;
  Form: TForm;
  DC: HDC;
  RenderingContext: TOSWContext;
  locOptions: TOSWRCOptions;
  locStencilBits, locAlphaBits, locColorBits: Integer;
  PS: TPaintStruct;
  I: Integer;
begin
  Result := 0;
  if UseShaders and not (dep_00901B49 and dep_00901B27 and dep_00901B6C and dep_00901B1C
    and dep_00901B47) then Exit;
  if not (dep_00901BEC and dep_00901BED) then Exit;
  Form := TForm.Create(nil);
  Form.Width := 1024;
  Form.Height := 768;
  dep_004087B4(Form.Handle, PS);
  try
    DC := dep_004089EC(Form.Handle);
    RenderingContext := dep_00902E5C.CreateContext;
    locOptions := [];
    locOptions := locOptions + [rcoDoubleBuffered];
    locColorBits := cColorDepthToColorBits[cdDefault];
    locStencilBits := 0;
    locAlphaBits := 0;
    RenderingContext.Options := locOptions;
    RenderingContext.ColorBits := locColorBits;
    RenderingContext.DepthBits := cDepthPrecisionToDepthBits[dpDefault];
    RenderingContext.StencilBits := locStencilBits;
    RenderingContext.AlphaBits := locAlphaBits;
    RenderingContext.AccumBits := 0;
    RenderingContext.AuxBuffers := 0;
    RenderingContext.AntiAliasing := aaDefault;
    RenderingContext.CreateContext(DC);
    RenderingContext.Activate;
    dep_00902164(0);
    dep_004AFC5C(0, 0, Form.Width, Form.Height);
    dep_004AFD74($1701);
    dep_004AFD4C;
    dep_004AFED4(45, Form.Width / Form.Height, 1, 50);
    dep_004AFD74($1700);
    dep_004AFD4C;
    dep_004AFB24(0, 0, 0, 1);
    dep_004AFB2C(1);
    dep_004AFB5C($203);
    dep_004AFB14($302, 1);
    dep_004AFDF4($1D01);
    if UseShaders then
    begin
      ShaderProgram := TOSWProgramHandle.Create;
      VertexSource := dep_0089A764('.\data\shaders\obj\test.config.vert');
      FragmentSource := dep_0089A764('.\data\shaders\obj\test.config.frag');
      dep_00848410(VertexSource);
      dep_00848410(FragmentSource);
      ShaderProgram.AllocateHandle;
      ShaderProgram.AddShader(TOSWVertexShaderHandle, VertexSource);
      ShaderProgram.AddShader(TOSWFragmentShaderHandle, FragmentSource);
      ShaderProgram.LinkProgram;
    end;
    dep_00891630(StartTime);
    dep_00891638(Frequency);
    Frames := 0;
    repeat
      dep_004AFB1C($4100);
      dep_004AFD74($1700);
      dep_004AFD4C;
      dep_004AFE6C(0, 0, -2);
      if UseShaders then
        ShaderProgram.UseProgramObject;
      for I := 1 to dep_008FB9BC do
      begin
        dep_004AFC6C(4);
        dep_004AFD8C(0, 0, -1);
        dep_004AFE94(-1, -1, -I / 100000);
        dep_004AFD8C(0, 0, -1);
        dep_004AFE94(1, -1, -I / 100000);
        dep_004AFD8C(0, 0, -1);
        dep_004AFE94(1, 1, -I / 100000);
        dep_004AFCD4;
        dep_004AFC6C(4);
        dep_004AFD8C(0, 0, -1);
        dep_004AFE94(-1, -1, -I / 100000);
        dep_004AFD8C(0, 0, -1);
        dep_004AFE94(-1, 1, -I / 100000);
        dep_004AFD8C(0, 0, -1);
        dep_004AFE94(1, 1, -I / 100000);
        dep_004AFCD4;
      end;
      if UseShaders then
        ShaderProgram.EndUseProgramObject;
      dep_00408784(DC);
      Inc(Frames);
      dep_00891630(CurrentTime);
      if Assigned(OnProgress) then
        OnProgress(Sender, (CurrentTime - StartTime) / Frequency / dep_008FB9C0);
    until (CurrentTime - StartTime) / Frequency >= dep_008FB9C0;
    if UseShaders then
    begin
      ShaderProgram.DestroyHandle;
      ShaderProgram.Free;
    end;
    RenderingContext.Deactivate;
    RenderingContext.Destroy;
  except
  end;
  dep_00408944(Form.Handle, PS);
  Form.Free;
  Result := dep_004A6A5C(dep_008FB9BC * Frames * 2 / ((CurrentTime - StartTime) / Frequency));
end;

end.
