unit GT004AFF54;
interface
procedure dep_004AFF54; stdcall;
implementation
procedure dep_004AFF54; external 'opengl32.dll' name 'wglGetCurrentDC';
end.
