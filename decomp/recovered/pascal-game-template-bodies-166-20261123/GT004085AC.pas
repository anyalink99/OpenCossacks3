unit GT004085AC;
interface
procedure dep_004085AC; stdcall;
implementation
procedure dep_004085AC; external 'gdi32.dll' name 'GetCurrentPositionEx';
end.
