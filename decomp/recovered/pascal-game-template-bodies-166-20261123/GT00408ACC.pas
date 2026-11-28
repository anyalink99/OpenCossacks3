unit GT00408ACC;
interface
procedure dep_00408ACC; stdcall;
implementation
procedure dep_00408ACC; external 'user32.dll' name 'GetScrollInfo';
end.
