unit GT004089FC;
interface
procedure dep_004089FC; stdcall;
implementation
procedure dep_004089FC; external 'user32.dll' name 'GetDesktopWindow';
end.
