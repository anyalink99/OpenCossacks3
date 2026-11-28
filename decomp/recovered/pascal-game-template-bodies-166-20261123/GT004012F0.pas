unit GT004012F0;
interface
procedure dep_004012F0; stdcall;
implementation
procedure dep_004012F0; external 'kernel32.dll' name 'CreateFileA';
end.
