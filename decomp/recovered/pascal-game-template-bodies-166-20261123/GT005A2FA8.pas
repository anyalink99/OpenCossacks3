unit GT005A2FA8;
interface
procedure dep_005A2FA8; stdcall;
implementation
procedure dep_005A2FA8; external 'wsock32.dll' name 'ntohs';
end.
