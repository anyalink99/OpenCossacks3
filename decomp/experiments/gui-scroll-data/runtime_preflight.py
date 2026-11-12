"""Owned x86 OpenGL context preflight; never launches or changes the installed game."""
import argparse
import copy
import json
import subprocess
from pathlib import Path
import build

PROGRAM=r'''program GraphicsPreflight;
{$APPTYPE CONSOLE}
uses Windows,SysUtils,OpenGL;
var W:HWND;DC:HDC;RC:HGLRC;P:TPixelFormatDescriptor;F:Integer;
function Text(Name:Cardinal):string;
var V:PChar;
begin V:=PChar(glGetString(Name));if V=nil then Result:='' else Result:=V;end;
procedure Extension(Name:PChar);
var V:Pointer;
begin V:=wglGetProcAddress(Name);WriteLn(Name,'=',Ord((V<>nil)and(Cardinal(V)>3)and(Cardinal(V)<>$FFFFFFFF)));end;
begin
 W:=CreateWindowEx(0,'STATIC','Owned scrollbar graphics preflight',WS_POPUP,0,0,320,240,0,0,HInstance,nil);
 if W=0 then begin WriteLn('CreateWindowError=',GetLastError);Halt(1);end;
 DC:=GetDC(W);FillChar(P,SizeOf(P),0);P.nSize:=SizeOf(P);P.nVersion:=1;
 P.dwFlags:=PFD_DRAW_TO_WINDOW or PFD_SUPPORT_OPENGL or PFD_DOUBLEBUFFER;
 P.iPixelType:=PFD_TYPE_RGBA;P.cColorBits:=32;P.cDepthBits:=24;P.iLayerType:=PFD_MAIN_PLANE;
 F:=ChoosePixelFormat(DC,@P);
 if(F=0)or not SetPixelFormat(DC,F,@P)then begin WriteLn('PixelFormatError=',GetLastError);Halt(2);end;
 RC:=wglCreateContext(DC);
 if(RC=0)or not wglMakeCurrent(DC,RC)then begin WriteLn('ContextError=',GetLastError);Halt(3);end;
 WriteLn('vendor=',Text(GL_VENDOR));WriteLn('renderer=',Text(GL_RENDERER));WriteLn('version=',Text(GL_VERSION));
 Extension('glActiveTexture');Extension('glCreateShader');Extension('glCreateShaderObjectARB');
 Extension('glBindFramebuffer');Extension('glBindFramebufferEXT');
 wglMakeCurrent(0,0);wglDeleteContext(RC);ReleaseDC(W,DC);DestroyWindow(W);
end.
'''


def run(assets):
    assets=assets.resolve()
    build.require(assets.is_dir(),'Asset directory not found')
    work=build.ROOT/'.local/gui-scroll-followup/graphics'
    directory=work/'probe'
    directory.mkdir(parents=True,exist_ok=True)
    source=directory/'GraphicsPreflight.dpr'
    source.write_bytes(PROGRAM.encode())
    project=build.ROOT/'decomp/recovered'
    cfg=copy.deepcopy(json.loads((project/'project.json').read_bytes())['pascal'])
    for key in ('compiler','library_directory'):cfg[key]=str((project/cfg[key]).resolve())
    for key in ('libraries','compiler_support'):
        for row in cfg.get(key,[]):row['path']=str((project/row['path']).resolve())
    cfg.update(source_directory='probe',entry_point=source.name,output_image='GraphicsPreflight.exe')
    build.prior.compile_pascal(work,cfg)
    result=subprocess.run([str(directory/'build/GraphicsPreflight.exe')],cwd=directory,
                          capture_output=True,text=True,timeout=15)
    report=dict(schema=1,assets=str(assets),assets_modified=False,game_launched=False,
        probe_architecture='x86',exit_code=result.returncode,
        observations=dict(line.split('=',1) for line in result.stdout.splitlines() if '=' in line),
        stderr=result.stderr,source_sha256=build.sha(source.read_bytes()),
        scope='Owned hidden Win32/OpenGL context only; this is not a game or scrollbar test.')
    build.write_json(work.parent/'graphics-preflight.json',report)
    print(json.dumps(report,indent=2))


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--assets',type=Path,required=True)
    run(parser.parse_args().assets)
