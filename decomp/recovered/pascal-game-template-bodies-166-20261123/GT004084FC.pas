unit GT004084FC;
interface
procedure dep_004084FC; stdcall;
implementation
procedure dep_004084FC; external 'gdi32.dll' name 'CreateDIBitmap';
end.
