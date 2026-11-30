unit GC004D10C8_CL2;

{ OSWScene globals used by TOSWSceneBuffer.CreateRC }

interface

uses Classes;

type
  { _Unit100 (OSWContext): TOSWContext (VMT 0x4BF1EC, size 0x44) }
  TOSWContext = class(TObject)
  public
    procedure BindTexture; virtual; abstract;                      { pbuffer render texture }
    procedure ReleaseTexture; virtual; abstract;
    procedure SetCubeMapFace(Face: Integer); virtual; abstract;
  protected
    procedure DoCreateContext(OutputDevice: Integer); virtual; abstract;
    procedure DoCreateMemoryContext(OutputDevice, Width, Height: Integer;
      BufferCount: Integer = 1); virtual; abstract;
    function DoShareLists(AContext: TOSWContext): Boolean; virtual; abstract;
    procedure DoDestroyContext; virtual; abstract;
    procedure DoActivate; virtual; abstract;
    procedure DoDeactivate; virtual; abstract;
  public
    constructor dep_004BFA64; virtual;                             { Create }
    procedure dep_004C0110(OutputDevice: Integer);                 { CreateContext }
    procedure dep_004C01A8(OutputDevice, Width, Height: Integer;
      BufferCount: Integer = 1);                                   { CreateMemoryContext }
    procedure dep_004C0464;                                        { Activate }
    procedure dep_004C04C8;                                        { Deactivate }
    function IsValid: Boolean; virtual; abstract;
    procedure SwapBuffers; virtual; abstract;
    function RenderOutputDevice: Integer; virtual; abstract;
  end;

  { _Unit100 (OSWContext): TOSWContextManager (VMT 0x4BF89C, size 0x14) }
  TOSWContextManager = class(TObject)
  public
    function dep_004C1C18: TOSWContext;                            { CreateContext }
  end;

var
  dep_00902E5C: TOSWContextManager;    { GLContextManager }
  dep_00901B05: Boolean;               { GL_VERSION_1_1 }

resourcestring
  dep_004C62B4 = 'Need at least OpenGL version 1.1';

implementation

constructor TOSWContext.dep_004BFA64;
begin
end;

procedure TOSWContext.dep_004C0110(OutputDevice: Integer);
begin
end;

procedure TOSWContext.dep_004C01A8(OutputDevice, Width, Height: Integer; BufferCount: Integer);
begin
end;

procedure TOSWContext.dep_004C0464;
begin
end;

procedure TOSWContext.dep_004C04C8;
begin
end;

function TOSWContextManager.dep_004C1C18: TOSWContext;
begin
  Result := nil;
end;

end.
