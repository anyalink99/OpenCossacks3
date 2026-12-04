unit C3GLTypes;
{ Win32 OpenGL ABI declarations used by the recovered sources. Derived from
  GLScene's OpenGL1x bindings (Project JEDI/Mike Lischke and contributors).
  No imported library code, VMT or compatibility model earns source credit. }
interface
uses Windows;
type
 GLenum=Cardinal;TGLEnum=Cardinal;PGLenum=^TGLEnum;
 GLboolean=ByteBool;TGLboolean=ByteBool;PGLboolean=^TGLboolean;
 GLbitfield=Cardinal;TGLbitfield=Cardinal;
 GLbyte=ShortInt;TGLbyte=ShortInt;PGLbyte=^TGLbyte;
 GLshort=SmallInt;TGLshort=SmallInt;PGLshort=^TGLshort;
 GLint=Integer;TGLint=Integer;PGLint=^TGLint;
 GLsizei=Integer;TGLsizei=Integer;PGLsizei=^TGLsizei;
 GLubyte=Byte;TGLubyte=Byte;PGLubyte=^TGLubyte;
 GLushort=Word;TGLushort=Word;PGLushort=^TGLushort;
 GLuint=Cardinal;TGLuint=Cardinal;PGLuint=^TGLuint;
 GLfloat=Single;TGLfloat=Single;PGLfloat=^TGLfloat;
 GLclampf=Single;TGLclampf=Single;
 GLdouble=Double;TGLdouble=Double;PGLdouble=^TGLdouble;
 GLclampd=Double;TGLclampd=Double;
 GLvoid=Pointer;PGLvoid=Pointer;PGLPointer=^Pointer;
 GLhandleARB=Cardinal;PGLhandleARB=^GLhandleARB;PGLPCharArray=^PAnsiChar;
 TVector4p=array[0..3]of Pointer;
 TAffineVector=array[0..2]of Single;TVector=array[0..3]of Single;
 TMatrix=array[0..3]of TVector;
const
 GL_ARRAY_BUFFER_ARB=$8892;
 GL_ELEMENT_ARRAY_BUFFER_ARB=$8893;
 GL_FRAGMENT_SHADER_ARB=$8B30;
 GL_NO_ERROR=0;
 GL_OBJECT_COMPILE_STATUS_ARB=$8B81;
 GL_OBJECT_INFO_LOG_LENGTH_ARB=$8B84;
 GL_OBJECT_LINK_STATUS_ARB=$8B82;
 GL_OBJECT_VALIDATE_STATUS_ARB=$8B83;
 GL_PIXEL_COUNT_NV=$8866;
 GL_TEXTURE0_ARB=$84C0;
 GL_TEXTURE1_ARB=$84C1;
 GL_VERTEX_SHADER_ARB=$8B31;
implementation
end.
