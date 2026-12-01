{$H+,I-,R-,O+,W-}
unit GB004053F8_V1;
interface
procedure dep_00401358(ExitCode: Integer); stdcall;
procedure EndThread(ExitCode: Integer);
implementation
procedure dep_00401358(ExitCode: Integer); stdcall;
begin
end;

procedure EndThread(ExitCode: Integer);
begin
  dep_00401358(ExitCode);
end;
end.
