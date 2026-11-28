unit GT004012F8;
interface
procedure dep_004012F8; stdcall;
implementation
procedure dep_004012F8; external 'kernel32.dll' name 'GetFileType';
end.
