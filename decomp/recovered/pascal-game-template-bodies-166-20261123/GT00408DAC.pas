unit GT00408DAC;
interface
procedure dep_00408DAC; stdcall;
implementation
procedure dep_00408DAC; external 'user32.dll' name 'SetParent';
end.
