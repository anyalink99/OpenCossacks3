unit GB004D10C8_CL2;

{ OSWScene port of GLScene's TGLSceneBuffer.CreateRC: creates the rendering context
  (a memory context of the viewport's size, or a context on the device), checks the
  OpenGL version, sets the viewport and the initial states and clears to the
  background colour. }

interface

uses Classes, SysUtils, Graphics, GC004D10C8_CL2;

type
  { OSWScene.EOpenGLError (VMT 0x4C93B4) }
  TC004C9368 = class(Exception)
  end;

  { OSWVectorTypes }
  TVector = array[0..3] of Single;
  TColorVector = TVector;
  TMatrix = array[0..3] of TVector;
  TRectangle = record
    Left, Top, Width, Height: Integer;
  end;

  { OSWMisc.TOSWUpdateAbleObject (VMT 0x890110, size 0x18) }
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    FOnNotifyChange: TNotifyEvent;
  end;

  { OSWPersistentClasses }
  TPersistentObject = class(TPersistent)
  end;
  TPersistentObjectList = class(TPersistentObject)
  end;

  { _Unit104 }
  TOSWStateCache = class(TObject)
  end;

  { OSWScene.TOSWSceneBuffer (VMT 0x4C8BA8, size 0x1AC) }
  TOSWSceneBuffer = class(TOSWUpdateAbleObject)
  private
    FGLStates: TOSWStateCache;
    FRendering: Boolean;
    FRenderingContext: TOSWContext;
    FAfterRenderEffects: TPersistentObjectList;
    FProjectionMatrix: TMatrix;
    FViewMatrix: TMatrix;
    FViewMatrixStack: array of TMatrix;
    FProjectionMatrixStack: array of TMatrix;
    FBaseProjectionMatrix: TMatrix;
    FCameraAbsolutePosition: TVector;
    FViewPort: TRectangle;
    FFaceCulling: Boolean;
    FFogEnable: Boolean;
    FLighting: Boolean;
    FDepthTest: Boolean;
    FBackgroundColor: TColor;
  public
    procedure dep_004D0F88(Context: TOSWContext);   { SetupRenderingContext }
    procedure sub_004D10C8(DeviceHandle: Cardinal; MemoryContext: Boolean; BufferCount: Integer);  { CreateRC }
    procedure dep_004D12D8;                          { DestroyRC }
    procedure dep_004D13D4;                          { SetupRCOptions }
  end;

procedure dep_0089151C(var Obj);                                     { FreeAndNil }
function dep_004F20C4(AColor: TColor; Alpha: Single = 1): TColorVector; { ConvertWinColor }
procedure dep_004AFC5C(X, Y, Width, Height: Integer); stdcall;        { glViewport }
procedure dep_004AFB24(Red, Green, Blue, Alpha: Single); stdcall;     { glClearColor }

implementation

procedure TOSWSceneBuffer.dep_004D0F88(Context: TOSWContext);
begin
end;

procedure TOSWSceneBuffer.dep_004D12D8;
begin
end;

procedure TOSWSceneBuffer.dep_004D13D4;
begin
end;

procedure dep_0089151C(var Obj);
begin
end;

function dep_004F20C4(AColor: TColor; Alpha: Single): TColorVector;
begin
  FillChar(Result, SizeOf(Result), 0);
end;

procedure dep_004AFC5C(X, Y, Width, Height: Integer); stdcall;
begin
end;

procedure dep_004AFB24(Red, Green, Blue, Alpha: Single); stdcall;
begin
end;

procedure TOSWSceneBuffer.sub_004D10C8(DeviceHandle: Cardinal; MemoryContext: Boolean; BufferCount: Integer);
var
  BackColor: TColorVector;
begin
  dep_004D12D8;
  FRendering := True;
  try
    FRenderingContext := dep_00902E5C.dep_004C1C18;
    if FRenderingContext = nil then
      raise Exception.Create('Failed to create RenderingContext.');
    dep_004D0F88(FRenderingContext);
    with FRenderingContext do
    try
      if MemoryContext then
        dep_004C01A8(DeviceHandle, FViewPort.Width, FViewPort.Height, BufferCount)
      else
        dep_004C0110(DeviceHandle);
    except
      dep_0089151C(FRenderingContext);
      raise;
    end;
    if FRenderingContext.IsValid then
    begin
      FRenderingContext.dep_004C0464;
      try
        if not dep_00901B05 then
          raise TC004C9368.Create(dep_004C62B4);
        dep_004AFC5C(0, 0, FViewPort.Width, FViewPort.Height);
        dep_004D13D4;
        BackColor := dep_004F20C4(FBackgroundColor);
        dep_004AFB24(BackColor[0], BackColor[1], BackColor[2], BackColor[3]);
      finally
        FRenderingContext.dep_004C04C8;
      end;
    end;
  finally
    FRendering := False;
  end;
end;

end.
