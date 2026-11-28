unit GT004080DC;
interface
procedure dep_004080DC; stdcall;
implementation
procedure dep_004080DC; external 'advapi32.dll' name 'RegFlushKey';
end.
