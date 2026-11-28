unit GT004AFCCC;
interface
procedure dep_004AFCCC; stdcall;
implementation
procedure dep_004AFCCC; external 'opengl32.dll' name 'glEnableClientState';
end.
