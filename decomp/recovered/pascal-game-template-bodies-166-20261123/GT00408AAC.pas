unit GT00408AAC;
interface
procedure dep_00408AAC; stdcall;
implementation
procedure dep_00408AAC; external 'user32.dll' name 'GetMessageTime';
end.
