unit GT004AFCBC;
interface
procedure dep_004AFCBC; stdcall;
implementation
procedure dep_004AFCBC; external 'opengl32.dll' name 'glDeleteLists';
end.
