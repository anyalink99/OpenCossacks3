unit GT004086DC;
interface
procedure dep_004086DC; stdcall;
implementation
procedure dep_004086DC; external 'gdi32.dll' name 'SelectClipRgn';
end.
