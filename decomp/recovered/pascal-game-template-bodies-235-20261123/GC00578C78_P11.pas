unit GC00578C78_P11;
{ OpenGL import unit data used by TOSWWin32Context.DoCreateMemoryContext: extension flags,
  the WGL_ARB_pbuffer and GL_ARB_draw_buffers entry points and the MRT buffer list. }
interface
uses Windows;
var
  dep_00901B34: Boolean;     { GL_NV_multisample_filter_hint }
  dep_00901BC6: Boolean;     { GL_ARB_multisample }
  dep_00901BEC: Boolean;     { WGL_ARB_pbuffer }
  dep_00901BED: Boolean;     { WGL_ARB_pixel_format }
  dep_00901BEF: Boolean;     { WGL_ARB_render_texture }
  dep_00901BF5: Boolean;     { WGL_NV_render_depth_texture }
  dep_0090212C: function(hDC: HDC; iPixelFormat, iWidth, iHeight: Integer; const piAttribList: PInteger): Integer; stdcall;  { wglCreatePbufferARB }
  dep_00902130: function(hPbuffer: Integer): HDC; stdcall;                       { wglGetPbufferDCARB }
  dep_00902134: function(hPbuffer: Integer; hDC: HDC): Integer; stdcall;         { wglReleasePbufferDCARB }
  dep_00902138: function(hPbuffer: Integer): LongBool; stdcall;                  { wglDestroyPbufferARB }
  dep_00902498: procedure(n: Integer; const bufs: PCardinal); stdcall;           { glDrawBuffersARB }
  dep_008F4C78: array[0..3] of Cardinal;                                         { MRT_BUFFERS }
implementation
end.
