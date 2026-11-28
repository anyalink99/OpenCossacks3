unit GT00408ADC;
interface
procedure dep_00408ADC; stdcall;
implementation
procedure dep_00408ADC; external 'user32.dll' name 'GetScrollRange';
end.
