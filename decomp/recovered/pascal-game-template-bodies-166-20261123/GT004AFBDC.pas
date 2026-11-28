unit GT004AFBDC;
interface
procedure dep_004AFBDC; stdcall;
implementation
procedure dep_004AFBDC; external 'opengl32.dll' name 'glHint';
end.
