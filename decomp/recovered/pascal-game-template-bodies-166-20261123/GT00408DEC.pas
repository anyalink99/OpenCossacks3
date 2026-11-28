unit GT00408DEC;
interface
procedure dep_00408DEC; stdcall;
implementation
procedure dep_00408DEC; external 'user32.dll' name 'SetWindowLongA';
end.
