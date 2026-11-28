unit GT004085EC;
interface
procedure dep_004085EC; stdcall;
implementation
procedure dep_004085EC; external 'gdi32.dll' name 'GetFontLanguageInfo';
end.
