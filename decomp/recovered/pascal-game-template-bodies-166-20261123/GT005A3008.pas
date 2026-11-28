unit GT005A3008;
interface
procedure dep_005A3008; stdcall;
implementation
procedure dep_005A3008; external 'wsock32.dll' name 'WSACancelAsyncRequest';
end.
