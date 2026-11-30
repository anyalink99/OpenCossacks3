unit GB004C04C8_R3;
//SYM TOSWContext.Deactivate
//EXTRA GCOSWContext_G4.pas
//BIND SysInit.@GetTls=407D4C
{ _Unit100 (OSW port of GLScene GLContext): TOSWContext.Activate.
  TOSWContext (VMT 0x4BF1EC): fields as initialised by its Create 004BFA64, slots 0..8
  abstract (the VMT holds @AbstractError), Create at slot 9, IsValid/SwapBuffers/
  RenderOutputDevice at 0x28..0x30. }
interface
uses Classes, SysUtils, GCOSWContext_G4;
type
  TC004BF8C4 = class(Exception);
  TOSWContext = class(TObject)
  private
    FColorBits: Integer;
    FAlphaBits: Integer;
    FDepthBits: Integer;
    FStencilBits: Integer;
    FAccumBits: Integer;
    FAuxBuffers: Integer;
    FAntiAliasing: Byte;
    FOptions: set of 0..7;
    FOnDestroyContext: TNotifyEvent;
    FManager: TObject;
    FActivationCount: Integer;
    FOwnedHandles: TList;
    FFlag34, FFlag35, FFlag36, FFlag37: Boolean;
    FAcceleration: Byte;
    FSharedContexts: TList;
    FFlag40: Boolean;
  protected
    procedure DoCreateContext(outputDevice: Integer); virtual; abstract;
    procedure DoCreateMemoryContext(outputDevice, width, height: Integer); virtual; abstract;
    procedure DoShareLists(aContext: TOSWContext); virtual; abstract;
    procedure DoDestroyContext; virtual; abstract;
    procedure V10; virtual; abstract;
    procedure V14; virtual; abstract;
    procedure V18; virtual; abstract;
    procedure DoActivate; virtual; abstract;
    procedure DoDeactivate; virtual; abstract;
  public
    constructor Create; virtual;
    function IsValid: Boolean; virtual; abstract;
    procedure SwapBuffers; virtual; abstract;
    function RenderOutputDevice: Integer; virtual; abstract;
    procedure Activate;
    procedure Deactivate;
  end;

implementation

resourcestring
  cContextNotCreated = 'Context not created';

var
  dep_008F4D28: Boolean;

constructor TOSWContext.Create;
begin
end;

procedure TOSWContext.Activate;
begin
  if IsValid and (FActivationCount = 0) then
  begin
    try
      DoActivate;
    except
    end;
    vCurrentGLContext := Self;
  end;
  Inc(FActivationCount);
end;

procedure TOSWContext.Deactivate;
begin
  if (vCurrentGLContext = Self) and (FActivationCount > 0) then
  begin
    Dec(FActivationCount);
    if FActivationCount = 0 then
    begin
      if not IsValid then
        raise TC004BF8C4.Create(cContextNotCreated);
      if not dep_008F4D28 then
        DoDeactivate;
      vCurrentGLContext := nil;
    end;
  end;
end;

end.
