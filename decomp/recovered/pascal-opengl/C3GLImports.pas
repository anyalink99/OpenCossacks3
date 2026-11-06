unit C3GLImports;
{ Explicit owned CPU dispatch models for original imported core GL functions.
  These function bodies are NEVER installed or counted. Engine callers bind to
  the original named DLL import thunks; fixture callbacks must be supplied. }
interface
uses SysUtils,C3GLTypes;
type
 TCore_glCallList=procedure(list: TGLuint);stdcall;
 TCore_glDeleteLists=procedure(list: TGLuint; range: TGLsizei);stdcall;
 TCore_glDeleteTextures=procedure(n: TGLsizei; textures: PGLuint);stdcall;
 TCore_glDisable=procedure(cap: TGLEnum);stdcall;
 TCore_glDisableClientState=procedure(aarray: TGLEnum);stdcall;
 TCore_glEnable=procedure(cap: TGLEnum);stdcall;
 TCore_glEnableClientState=procedure(aarray: TGLEnum);stdcall;
 TCore_glEndList=procedure;stdcall;
 TCore_glGenLists=function(range: TGLsizei):TGLuint;stdcall;
 TCore_glGenTextures=procedure(n: TGLsizei; textures: PGLuint);stdcall;
 TCore_glGetError=function:TGLuint;stdcall;
 TCore_glNewList=procedure(list: TGLuint; mode: TGLEnum);stdcall;
 TCore_glTexCoord2f=procedure(s, t: TGLfloat);stdcall;
 TCore_glTexCoord2fv=procedure(v: PGLfloat);stdcall;
 TCore_glTexCoord3f=procedure(s, t, r: TGLfloat);stdcall;
 TCore_glTexCoord3fv=procedure(v: PGLfloat);stdcall;
 TCore_glTexCoord4f=procedure(s, t, r, q: TGLfloat);stdcall;
 TCore_glTexCoord4fv=procedure(v: PGLfloat);stdcall;
 TCore_glTexCoordPointer=procedure(size: TGLint; atype: TGLEnum; stride: TGLsizei; data: pointer);stdcall;
 TCore_glTexGenf=procedure(coord, pname: TGLEnum; param: TGLfloat);stdcall;
 TCore_glTexGenfv=procedure(coord, pname: TGLEnum; params: PGLfloat);stdcall;
 TCore_glTexGeni=procedure(coord, pname: TGLEnum; param: TGLint);stdcall;
 TCore_glTexGeniv=procedure(coord, pname: TGLEnum; params: PGLint);stdcall;
 TCore_gluErrorString=function(errCode: TGLEnum):PChar;stdcall;
 TCoreDispatch=record
  glCallList:TCore_glCallList;
  glDeleteLists:TCore_glDeleteLists;
  glDeleteTextures:TCore_glDeleteTextures;
  glDisable:TCore_glDisable;
  glDisableClientState:TCore_glDisableClientState;
  glEnable:TCore_glEnable;
  glEnableClientState:TCore_glEnableClientState;
  glEndList:TCore_glEndList;
  glGenLists:TCore_glGenLists;
  glGenTextures:TCore_glGenTextures;
  glGetError:TCore_glGetError;
  glNewList:TCore_glNewList;
  glTexCoord2f:TCore_glTexCoord2f;
  glTexCoord2fv:TCore_glTexCoord2fv;
  glTexCoord3f:TCore_glTexCoord3f;
  glTexCoord3fv:TCore_glTexCoord3fv;
  glTexCoord4f:TCore_glTexCoord4f;
  glTexCoord4fv:TCore_glTexCoord4fv;
  glTexCoordPointer:TCore_glTexCoordPointer;
  glTexGenf:TCore_glTexGenf;
  glTexGenfv:TCore_glTexGenfv;
  glTexGeni:TCore_glTexGeni;
  glTexGeniv:TCore_glTexGeniv;
  gluErrorString:TCore_gluErrorString;
 end;
var CoreDispatch:TCoreDispatch;
procedure glCallList(list: TGLuint);stdcall;
procedure glDeleteLists(list: TGLuint; range: TGLsizei);stdcall;
procedure glDeleteTextures(n: TGLsizei; textures: PGLuint);stdcall;
procedure glDisable(cap: TGLEnum);stdcall;
procedure glDisableClientState(aarray: TGLEnum);stdcall;
procedure glEnable(cap: TGLEnum);stdcall;
procedure glEnableClientState(aarray: TGLEnum);stdcall;
procedure glEndList;stdcall;
function glGenLists(range: TGLsizei):TGLuint;stdcall;
procedure glGenTextures(n: TGLsizei; textures: PGLuint);stdcall;
function glGetError:TGLuint;stdcall;
procedure glNewList(list: TGLuint; mode: TGLEnum);stdcall;
procedure glTexCoord2f(s, t: TGLfloat);stdcall;
procedure glTexCoord2fv(v: PGLfloat);stdcall;
procedure glTexCoord3f(s, t, r: TGLfloat);stdcall;
procedure glTexCoord3fv(v: PGLfloat);stdcall;
procedure glTexCoord4f(s, t, r, q: TGLfloat);stdcall;
procedure glTexCoord4fv(v: PGLfloat);stdcall;
procedure glTexCoordPointer(size: TGLint; atype: TGLEnum; stride: TGLsizei; data: pointer);stdcall;
procedure glTexGenf(coord, pname: TGLEnum; param: TGLfloat);stdcall;
procedure glTexGenfv(coord, pname: TGLEnum; params: PGLfloat);stdcall;
procedure glTexGeni(coord, pname: TGLEnum; param: TGLint);stdcall;
procedure glTexGeniv(coord, pname: TGLEnum; params: PGLint);stdcall;
function gluErrorString(errCode: TGLEnum):PChar;stdcall;
implementation
procedure glCallList(list: TGLuint);stdcall;
begin
 if not Assigned(CoreDispatch.glCallList)then raise Exception.Create('Missing owned GL callback: glCallList');
 CoreDispatch.glCallList(list);
end;
procedure glDeleteLists(list: TGLuint; range: TGLsizei);stdcall;
begin
 if not Assigned(CoreDispatch.glDeleteLists)then raise Exception.Create('Missing owned GL callback: glDeleteLists');
 CoreDispatch.glDeleteLists(list,range);
end;
procedure glDeleteTextures(n: TGLsizei; textures: PGLuint);stdcall;
begin
 if not Assigned(CoreDispatch.glDeleteTextures)then raise Exception.Create('Missing owned GL callback: glDeleteTextures');
 CoreDispatch.glDeleteTextures(n,textures);
end;
procedure glDisable(cap: TGLEnum);stdcall;
begin
 if not Assigned(CoreDispatch.glDisable)then raise Exception.Create('Missing owned GL callback: glDisable');
 CoreDispatch.glDisable(cap);
end;
procedure glDisableClientState(aarray: TGLEnum);stdcall;
begin
 if not Assigned(CoreDispatch.glDisableClientState)then raise Exception.Create('Missing owned GL callback: glDisableClientState');
 CoreDispatch.glDisableClientState(aarray);
end;
procedure glEnable(cap: TGLEnum);stdcall;
begin
 if not Assigned(CoreDispatch.glEnable)then raise Exception.Create('Missing owned GL callback: glEnable');
 CoreDispatch.glEnable(cap);
end;
procedure glEnableClientState(aarray: TGLEnum);stdcall;
begin
 if not Assigned(CoreDispatch.glEnableClientState)then raise Exception.Create('Missing owned GL callback: glEnableClientState');
 CoreDispatch.glEnableClientState(aarray);
end;
procedure glEndList;stdcall;
begin
 if not Assigned(CoreDispatch.glEndList)then raise Exception.Create('Missing owned GL callback: glEndList');
 CoreDispatch.glEndList();
end;
function glGenLists(range: TGLsizei):TGLuint;stdcall;
begin
 if not Assigned(CoreDispatch.glGenLists)then raise Exception.Create('Missing owned GL callback: glGenLists');
 Result:=CoreDispatch.glGenLists(range);
end;
procedure glGenTextures(n: TGLsizei; textures: PGLuint);stdcall;
begin
 if not Assigned(CoreDispatch.glGenTextures)then raise Exception.Create('Missing owned GL callback: glGenTextures');
 CoreDispatch.glGenTextures(n,textures);
end;
function glGetError:TGLuint;stdcall;
begin
 if not Assigned(CoreDispatch.glGetError)then raise Exception.Create('Missing owned GL callback: glGetError');
 Result:=CoreDispatch.glGetError();
end;
procedure glNewList(list: TGLuint; mode: TGLEnum);stdcall;
begin
 if not Assigned(CoreDispatch.glNewList)then raise Exception.Create('Missing owned GL callback: glNewList');
 CoreDispatch.glNewList(list,mode);
end;
procedure glTexCoord2f(s, t: TGLfloat);stdcall;
begin
 if not Assigned(CoreDispatch.glTexCoord2f)then raise Exception.Create('Missing owned GL callback: glTexCoord2f');
 CoreDispatch.glTexCoord2f(s,t);
end;
procedure glTexCoord2fv(v: PGLfloat);stdcall;
begin
 if not Assigned(CoreDispatch.glTexCoord2fv)then raise Exception.Create('Missing owned GL callback: glTexCoord2fv');
 CoreDispatch.glTexCoord2fv(v);
end;
procedure glTexCoord3f(s, t, r: TGLfloat);stdcall;
begin
 if not Assigned(CoreDispatch.glTexCoord3f)then raise Exception.Create('Missing owned GL callback: glTexCoord3f');
 CoreDispatch.glTexCoord3f(s,t,r);
end;
procedure glTexCoord3fv(v: PGLfloat);stdcall;
begin
 if not Assigned(CoreDispatch.glTexCoord3fv)then raise Exception.Create('Missing owned GL callback: glTexCoord3fv');
 CoreDispatch.glTexCoord3fv(v);
end;
procedure glTexCoord4f(s, t, r, q: TGLfloat);stdcall;
begin
 if not Assigned(CoreDispatch.glTexCoord4f)then raise Exception.Create('Missing owned GL callback: glTexCoord4f');
 CoreDispatch.glTexCoord4f(s,t,r,q);
end;
procedure glTexCoord4fv(v: PGLfloat);stdcall;
begin
 if not Assigned(CoreDispatch.glTexCoord4fv)then raise Exception.Create('Missing owned GL callback: glTexCoord4fv');
 CoreDispatch.glTexCoord4fv(v);
end;
procedure glTexCoordPointer(size: TGLint; atype: TGLEnum; stride: TGLsizei; data: pointer);stdcall;
begin
 if not Assigned(CoreDispatch.glTexCoordPointer)then raise Exception.Create('Missing owned GL callback: glTexCoordPointer');
 CoreDispatch.glTexCoordPointer(size,atype,stride,data);
end;
procedure glTexGenf(coord, pname: TGLEnum; param: TGLfloat);stdcall;
begin
 if not Assigned(CoreDispatch.glTexGenf)then raise Exception.Create('Missing owned GL callback: glTexGenf');
 CoreDispatch.glTexGenf(coord,pname,param);
end;
procedure glTexGenfv(coord, pname: TGLEnum; params: PGLfloat);stdcall;
begin
 if not Assigned(CoreDispatch.glTexGenfv)then raise Exception.Create('Missing owned GL callback: glTexGenfv');
 CoreDispatch.glTexGenfv(coord,pname,params);
end;
procedure glTexGeni(coord, pname: TGLEnum; param: TGLint);stdcall;
begin
 if not Assigned(CoreDispatch.glTexGeni)then raise Exception.Create('Missing owned GL callback: glTexGeni');
 CoreDispatch.glTexGeni(coord,pname,param);
end;
procedure glTexGeniv(coord, pname: TGLEnum; params: PGLint);stdcall;
begin
 if not Assigned(CoreDispatch.glTexGeniv)then raise Exception.Create('Missing owned GL callback: glTexGeniv');
 CoreDispatch.glTexGeniv(coord,pname,params);
end;
function gluErrorString(errCode: TGLEnum):PChar;stdcall;
begin
 if not Assigned(CoreDispatch.gluErrorString)then raise Exception.Create('Missing owned GL callback: gluErrorString');
 Result:=CoreDispatch.gluErrorString(errCode);
end;
end.
