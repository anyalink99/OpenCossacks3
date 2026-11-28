unit GT004AFBCC;
interface
procedure dep_004AFBCC; stdcall;
implementation
procedure dep_004AFBCC; external 'opengl32.dll' name 'glGetString';
end.
