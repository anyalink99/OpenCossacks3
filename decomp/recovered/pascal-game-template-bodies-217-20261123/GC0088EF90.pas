unit GC0088EF90;
interface
uses Classes;
type
TGLState = (e00,e01,e02,e03,e04,e05,e06,e07,e08,e09,e10,e11,e12,e13,e14,e15,e16,e17,e18,e19,e20,e21,e22,e23,e24,e25,e26,e27,e28,e29,e30,e31,e32,e33,e34,e35,e36,e37,e38,e39,e40);
TRenderContextInfo = record
  Pad: array[0..$63] of Byte;
  GLStates: TObject;
end;
TOSWCadenceAbleComponent = class(TComponent)
  public
  procedure DoProgress(Sender: TObject); virtual;
end;
TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
  procedure NotifyChange(Sender: TObject); virtual;
end;
TOSWShader = class(TOSWUpdateAbleComponent)
  private
  FEnabled: Boolean;
  FLibMatUsers: TList;
  FVirtualHandle: TObject;
  FShaderStyle: Byte;
  FUpdateCount: Integer;
  FShaderActive, FShaderInitialized: Boolean;
  protected
  procedure dep_004EB68C; virtual;
  procedure DoApply(var rci: TRenderContextInfo; Sender: TObject); virtual; abstract;
  function DoUnApply(var rci: TRenderContextInfo): Boolean; virtual; abstract;
  procedure dep_004EB690; virtual;
  procedure dep_004EB694;
  procedure dep_004EB6C8;
  procedure dep_004EB7EC(Sender: TObject; var Handle: Integer);
  procedure dep_004EB7FC(Sender: TObject; var Handle: Integer);
  procedure dep_004EB804(Value: Boolean);
  property ShaderActive: Boolean read FShaderActive;
  procedure dep_004EB810(LibMat: TObject);
  procedure dep_004EB834(LibMat: TObject);
  public
  constructor Create(AOwner: TComponent); override;
  destructor Destroy; override;
  procedure NotifyChange(Sender: TObject); override;
  procedure dep_004EB760(var rci: TRenderContextInfo; Sender: TObject);
  function dep_004EB794(var rci: TRenderContextInfo): Boolean;
  function dep_004EB7B8(Shader: TOSWShader): Boolean; virtual;
  procedure V4C; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure dep_004EB7C0(aState: TGLState); virtual;
  procedure dep_004EB7D4(aState: TGLState); virtual;
  procedure dep_004EB7E8; virtual;
  procedure V60; virtual; abstract;
  procedure V64; virtual; abstract;
  property ShaderStyle: Byte read FShaderStyle write FShaderStyle;
  published
  property Enabled: Boolean read FEnabled write dep_004EB804 default True;
end;
implementation
procedure TOSWCadenceAbleComponent.DoProgress(Sender: TObject); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWShader.dep_004EB68C; begin end;
procedure TOSWShader.dep_004EB690; begin end;
procedure TOSWShader.dep_004EB694; begin end;
procedure TOSWShader.dep_004EB6C8; begin end;
procedure TOSWShader.dep_004EB7EC(Sender: TObject; var Handle: Integer); begin end;
procedure TOSWShader.dep_004EB7FC(Sender: TObject; var Handle: Integer); begin end;
procedure TOSWShader.dep_004EB804(Value: Boolean); begin end;
procedure TOSWShader.dep_004EB810(LibMat: TObject); begin end;
procedure TOSWShader.dep_004EB834(LibMat: TObject); begin end;
constructor TOSWShader.Create(AOwner: TComponent); begin inherited; end;
destructor TOSWShader.Destroy; begin inherited; end;
procedure TOSWShader.NotifyChange(Sender: TObject); begin end;
procedure TOSWShader.dep_004EB760(var rci: TRenderContextInfo; Sender: TObject); begin end;
function TOSWShader.dep_004EB794(var rci: TRenderContextInfo): Boolean; begin Result := False; end;
function TOSWShader.dep_004EB7B8(Shader: TOSWShader): Boolean; begin Result := Shader = Self; end;
procedure TOSWShader.dep_004EB7C0(aState: TGLState); begin end;
procedure TOSWShader.dep_004EB7D4(aState: TGLState); begin end;
procedure TOSWShader.dep_004EB7E8; begin end;
end.
