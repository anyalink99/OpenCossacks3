unit GT006079B8;
interface
procedure dep_006079B8; stdcall;
implementation
procedure dep_006079B8; external 'powrprof.dll' name 'CallNtPowerInformation';
end.
