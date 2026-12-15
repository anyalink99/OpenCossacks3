unit OSWViewer;

interface

uses OSWContext;

procedure SetupVSync(Value: TVSyncMode); // @addr $579554

implementation

uses OSWOpenGL;

{ @routine $579554 SetupVSync }
procedure SetupVSync(Value: TVSyncMode);
{$IFDEF LINUX}
begin
  if GLX_SGI_swap_control then
    case Value of
      vsmSync: glXSwapIntervalSGI(1);
      vsmNoSync: glXSwapIntervalSGI(0);
    end;
{$ELSE}
var
  Interval: Integer;
begin
  if not WGL_EXT_swap_control then Exit;
  Interval := wglGetSwapIntervalEXT;
  case Value of
    vsmSync: if Interval <> 1 then wglSwapIntervalEXT(1);
    vsmNoSync: if Interval <> 0 then wglSwapIntervalEXT(0);
  end;
{$ENDIF}
end;
{ @end $579554 }

// @unit-initialization $5795C4
// @unit-finalization $579594
initialization
finalization
end.
