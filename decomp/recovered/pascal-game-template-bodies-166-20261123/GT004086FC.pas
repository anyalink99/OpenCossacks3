unit GT004086FC;
interface
procedure dep_004086FC; stdcall;
implementation
procedure dep_004086FC; external 'gdi32.dll' name 'SetBkMode';
end.
