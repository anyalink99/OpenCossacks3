unit GT004AFF64;
interface
procedure dep_004AFF64; stdcall;
implementation
procedure dep_004AFF64; external 'opengl32.dll' name 'wglShareLists';
end.
