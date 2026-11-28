unit GT004084EC;
interface
procedure dep_004084EC; stdcall;
implementation
procedure dep_004084EC; external 'gdi32.dll' name 'CreateCompatibleDC';
end.
