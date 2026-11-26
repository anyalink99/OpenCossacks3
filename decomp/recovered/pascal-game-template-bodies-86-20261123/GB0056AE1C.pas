//0056AE1C 139 GB0056AE1C.sub_0056AE1C @sub_0056AE1C
unit GB0056AE1C;
interface
function dep_004082BC(H: Cardinal; P: PChar): Pointer; stdcall;
procedure dep_0040535C(const Msg, FileName: AnsiString; Line: Integer);
function sub_0056AE1C(Handle: Cardinal; FunctionName: PChar): Pointer;
implementation
const FMOD_DLL = 'fmod.dll';
function dep_004082BC(H: Cardinal; P: PChar): Pointer; stdcall; begin Result := nil; end;
procedure dep_0040535C(const Msg, FileName: AnsiString; Line: Integer); begin end;
function sub_0056AE1C(Handle: Cardinal; FunctionName: PChar): Pointer;
begin
  Result := dep_004082BC(Handle, FunctionName);
  if Result = nil then
    dep_0040535C('Failed to find ' + FunctionName + ' in'#32 + FMOD_DLL, 'D:\project\cossacks.src\classes\oswbase\fmod\fmoddyn.pas', $240);
end;
end.
