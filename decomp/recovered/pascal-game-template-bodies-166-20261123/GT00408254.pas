unit GT00408254;
interface
procedure dep_00408254; stdcall;
implementation
procedure dep_00408254; external 'kernel32.dll' name 'GetDiskFreeSpaceA';
end.
