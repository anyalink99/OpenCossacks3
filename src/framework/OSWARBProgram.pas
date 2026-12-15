unit OSWARBProgram;

interface

uses OSWOpenGLTokens;

procedure LoadARBProgram(Target: GLenum; Source: AnsiString; var Handle: GLuint); // @unbound

implementation

uses SysUtils, OSWOpenGL;

const
  GL_VERTEX_PROGRAM_ARB = $8620;
  GL_FRAGMENT_PROGRAM_ARB = $8804;
  GL_PROGRAM_FORMAT_ASCII_ARB = $8875;
  GL_PROGRAM_ERROR_POSITION_ARB = $864B;
  GL_PROGRAM_ERROR_STRING_ARB = $8874;

procedure LoadARBProgram(Target: GLenum; Source: AnsiString; var Handle: GLuint);
var
  ErrorPosition: GLint;
  ErrorText: AnsiString;
begin
  if (Target = GL_VERTEX_PROGRAM_ARB) and not GL_ARB_vertex_program then
    raise Exception.Create('GL_ARB_vertex_program required!');
  if (Target = GL_FRAGMENT_PROGRAM_ARB) and not GL_ARB_fragment_program then
    raise Exception.Create('GL_ARB_fragment_program required!');
  glGenProgramsARB(1, @Handle);
  glBindProgramARB(Target, Handle);
  glProgramStringARB(Target, GL_PROGRAM_FORMAT_ASCII_ARB, Length(Source), PChar(Source));
  glGetIntegerv(GL_PROGRAM_ERROR_POSITION_ARB, @ErrorPosition);
  if ErrorPosition > -1 then
  begin
    ErrorText := AnsiString(glGetString(GL_PROGRAM_ERROR_STRING_ARB));
    raise Exception.CreateFmt('ARB Program Error - [Handle: %d][Pos: %d][Error %s]',
      [Handle, ErrorPosition, ErrorText]);
  end;
  CheckOpenGLError;
end;

// @unit-initialization $544AFC
// @unit-finalization $544ACC
initialization
finalization
end.
