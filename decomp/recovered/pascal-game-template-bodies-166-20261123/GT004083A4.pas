unit GT004083A4;
interface
procedure dep_004083A4; stdcall;
implementation
procedure dep_004083A4; external 'kernel32.dll' name 'OpenProcess';
end.
