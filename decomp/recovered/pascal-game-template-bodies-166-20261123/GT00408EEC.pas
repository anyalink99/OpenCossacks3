unit GT00408EEC;
interface
procedure dep_00408EEC; stdcall;
implementation
procedure dep_00408EEC; external 'user32.dll' name 'WindowFromPoint';
end.
