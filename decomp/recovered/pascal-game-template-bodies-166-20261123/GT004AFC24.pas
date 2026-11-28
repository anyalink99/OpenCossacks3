unit GT004AFC24;
interface
procedure dep_004AFC24; stdcall;
implementation
procedure dep_004AFC24; external 'opengl32.dll' name 'glReadPixels';
end.
