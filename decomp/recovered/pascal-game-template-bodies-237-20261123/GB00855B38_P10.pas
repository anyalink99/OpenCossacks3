unit GB00855B38_P10;
{ SYM TXWaterShader.dep_00855B38 }
{ TAIL }
interface
uses Classes;
type
  { _Unit100 GLSL handles: shader handle classes passed to AddShader by class reference
    (TC<VMT-76 slot> names bind the class references of VMT 0x4BF614 and 0x4BF688) }
  TOSWShaderHandle = class(TObject) end;
  TOSWShaderHandleClass = class of TOSWShaderHandle;
  TC004BF5C8 = class(TOSWShaderHandle) end;
  TOSWVertexShaderHandle = TC004BF5C8;
  TC004BF63C = class(TOSWShaderHandle) end;
  TOSWFragmentShaderHandle = TC004BF63C;

  { _Unit100.TOSWProgramHandle (VMT 0x4BF700): a GLSL program object }
  TC004BF6B4 = class(TObject)
  public
    constructor dep_004C05E0(AAllocate: Boolean);
    function dep_004C093C: string;
    function dep_004C0C9C(ShaderType: TOSWShaderHandleClass; const ShaderSource: string;
      TreatWarningsAsErrors: Boolean): Boolean;
    function dep_004C0EB4: Boolean;
    function dep_004C0EE8: Boolean;
  end;
  TOSWProgramHandle = TC004BF6B4;

  { OSWTexture.TOSWShader (VMT 0x4E7960, size 0x48; GLScene TGLShader layout, published Enabled at 0x30) }
  TOSWCadenceAbleComponent = class(TComponent) end;
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent) end;
  TOSWShader = class(TOSWUpdateAbleComponent)
  private
    FEnabled: Boolean;                 // 30
    FLibMatUsers: TList;               // 34
    FVirtualHandle: TObject;           // 38
    FShaderStyle: Byte;                // 3C
    FUpdateCount: Integer;             // 40
    FShaderActivated: Boolean;         // 44
  end;

  { XWaterShader.TXWaterShader (VMT 0x853768, size 0x240): GLSL water shader with its vertex/fragment program
    sources at 0x178/0x17C (managed fields of the RTTI init table) }
  TXWaterShader = class(TOSWShader)
  private
    F48: Integer;                      // 48
    F4C: Integer;                      // 4C
    FProgram: TOSWProgramHandle;       // 50
    F54: array[$54..$177] of Byte;     // 54..177: uniform locations and parameters, not identified here
    FVertexProgram: string;            // 178
    FFragmentProgram: string;          // 17C
    function dep_00854AC0: string;
    function dep_008551D8: string;
  public
    procedure dep_00855B38;
  end;

{ _Unit354: expands a shader source in place }
procedure dep_00848410(var Source: string);
{ debug: logs a message and returns it }
function dep_008CECB0(const Msg: string): string;
{ _Unit97: drains the pending OpenGL errors }
procedure dep_004B03B8;

implementation

constructor TC004BF6B4.dep_004C05E0(AAllocate: Boolean); begin end;
function TC004BF6B4.dep_004C093C: string; begin Result := ''; end;
function TC004BF6B4.dep_004C0C9C(ShaderType: TOSWShaderHandleClass; const ShaderSource: string;
  TreatWarningsAsErrors: Boolean): Boolean; begin Result := False; end;
function TC004BF6B4.dep_004C0EB4: Boolean; begin Result := False; end;
function TC004BF6B4.dep_004C0EE8: Boolean; begin Result := False; end;
function TXWaterShader.dep_00854AC0: string; begin Result := ''; end;
function TXWaterShader.dep_008551D8: string; begin Result := ''; end;
procedure dep_00848410(var Source: string); begin end;
function dep_008CECB0(const Msg: string): string; begin Result := ''; end;
procedure dep_004B03B8; begin end;

procedure TXWaterShader.dep_00855B38;
var
  Failed: Boolean;
begin
  if FProgram = nil then
  begin
    FProgram := TOSWProgramHandle.dep_004C05E0(True);
    dep_00854AC0;
    dep_00848410(FVertexProgram);
    dep_008551D8;
    dep_00848410(FFragmentProgram);
    Failed := False;
    try
      FProgram.dep_004C0C9C(TOSWVertexShaderHandle, FVertexProgram, False);
    except
      Failed := True;
      dep_008CECB0('WaterShaderVP - ' + FProgram.dep_004C093C);
    end;
    try
      if not Failed then
        FProgram.dep_004C0C9C(TOSWFragmentShaderHandle, FFragmentProgram, False);
    except
      Failed := True;
      dep_008CECB0('WaterShaderFP - ' + FProgram.dep_004C093C);
    end;
    if not FProgram.dep_004C0EB4 or not FProgram.dep_004C0EE8 or Failed then
      dep_004B03B8;
  end;
end;

end.
