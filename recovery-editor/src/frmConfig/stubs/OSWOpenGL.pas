unit OSWOpenGL;

interface

uses
  Windows;

const
  GL_COLOR_BUFFER_BIT = $4000;
  GL_DEPTH_BUFFER_BIT = $100;
  GL_ONE = 1;
  GL_SRC_ALPHA = $302;
  GL_TRIANGLES = 4;
  GL_LEQUAL = $203;
  GL_MODELVIEW = $1700;
  GL_PROJECTION = $1701;
  GL_SMOOTH = $1D01;

var
  GL_ARB_shader_objects: Boolean; // @00A36B4D
  GL_ARB_fragment_shader: Boolean; // @00A36B2B
  GL_ARB_vertex_shader: Boolean; // @00A36B70
  GL_ARB_depth_texture: Boolean; // @00A36B20
  GL_ARB_shadow: Boolean; // @00A36B4B
  WGL_ARB_pbuffer: Boolean; // @00A36BF0
  WGL_ARB_pixel_format: Boolean; // @00A36BF1
  wglSwapIntervalEXT: function(Interval: Integer): BOOL; stdcall; // @00A37168

procedure glBlendFunc(sfactor, dfactor: Cardinal); stdcall; // @004C0DD8
procedure glClear(mask: Cardinal); stdcall; // @004C0DE0
procedure glClearColor(red, green, blue, alpha: Single); stdcall; // @004C0DE8
procedure glClearDepth(depth: Double); stdcall; // @004C0DF0
procedure glDepthFunc(func: Cardinal); stdcall; // @004C0E20
procedure glViewport(x, y, width, height: Integer); stdcall; // @004C0F20
procedure glBegin(mode: Cardinal); stdcall; // @004C0F30
procedure glEnd; stdcall; // @004C0F98
procedure glLoadIdentity; stdcall; // @004C1010
procedure glMatrixMode(mode: Cardinal); stdcall; // @004C1038
procedure glNormal3f(nx, ny, nz: Single); stdcall; // @004C1050
procedure glShadeModel(mode: Cardinal); stdcall; // @004C10B8
procedure glTranslated(x, y, z: Double); stdcall; // @004C1130
procedure glVertex3f(x, y, z: Single); stdcall; // @004C1158
procedure gluPerspective(fovy, aspect, zNear, zFar: Double); stdcall; // @004C1198

implementation

procedure glBlendFunc(sfactor, dfactor: Cardinal); stdcall; {@004C0DD8}
begin
end;

procedure glClear(mask: Cardinal); stdcall; {@004C0DE0}
begin
end;

procedure glClearColor(red, green, blue, alpha: Single); stdcall; {@004C0DE8}
begin
end;

procedure glClearDepth(depth: Double); stdcall; {@004C0DF0}
begin
end;

procedure glDepthFunc(func: Cardinal); stdcall; {@004C0E20}
begin
end;

procedure glViewport(x, y, width, height: Integer); stdcall; {@004C0F20}
begin
end;

procedure glBegin(mode: Cardinal); stdcall; {@004C0F30}
begin
end;

procedure glEnd; stdcall; {@004C0F98}
begin
end;

procedure glLoadIdentity; stdcall; {@004C1010}
begin
end;

procedure glMatrixMode(mode: Cardinal); stdcall; {@004C1038}
begin
end;

procedure glNormal3f(nx, ny, nz: Single); stdcall; {@004C1050}
begin
end;

procedure glShadeModel(mode: Cardinal); stdcall; {@004C10B8}
begin
end;

procedure glTranslated(x, y, z: Double); stdcall; {@004C1130}
begin
end;

procedure glVertex3f(x, y, z: Single); stdcall; {@004C1158}
begin
end;

procedure gluPerspective(fovy, aspect, zNear, zFar: Double); stdcall; {@004C1198}
begin
end;

end.
