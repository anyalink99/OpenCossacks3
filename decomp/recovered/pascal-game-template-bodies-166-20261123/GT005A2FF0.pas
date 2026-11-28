unit GT005A2FF0;
interface
procedure dep_005A2FF0; stdcall;
implementation
procedure dep_005A2FF0; external 'wsock32.dll' name 'WSAAsyncSelect';
end.
