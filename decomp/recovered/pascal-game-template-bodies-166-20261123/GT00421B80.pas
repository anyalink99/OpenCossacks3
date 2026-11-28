unit GT00421B80;
interface
procedure dep_00421B80; stdcall;
implementation
procedure dep_00421B80; external 'ole32.dll' name 'CoUninitialize';
end.
