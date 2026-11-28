unit GT00408CDC;
interface
procedure dep_00408CDC; stdcall;
implementation
procedure dep_00408CDC; external 'user32.dll' name 'RegisterClipboardFormatA';
end.
