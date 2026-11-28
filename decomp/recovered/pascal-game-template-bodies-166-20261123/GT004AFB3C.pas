unit GT004AFB3C;
interface
procedure dep_004AFB3C; stdcall;
implementation
procedure dep_004AFB3C; external 'opengl32.dll' name 'glCopyTexImage2D';
end.
