unit GameUnit229;
{$I oc3.inc}

{ Vertical synchronisation setup (native 0x579554..0x5795CB), written from the disassembly of the game binary
  (r19). The mode byte is TOSWSceneViewer.VSync (+20C) / TXViewer's VSync mode: 0 = sync, 1 = no sync, other
  values leave the swap interval unchanged. }

interface

procedure Sub_00579554(VSyncMode: Byte);   { SetupVSync }

implementation

uses
  OSWOpenGL;

procedure Sub_00579554(VSyncMode: Byte);
var
  I: Integer;
begin
  if WGL_EXT_swap_control then
  begin
    I := wglGetSwapIntervalEXT();
    case VSyncMode of
      0: if I <> 1 then wglSwapIntervalEXT(1);
      1: if I <> 0 then wglSwapIntervalEXT(0);
    end;
  end;
end;

end.
