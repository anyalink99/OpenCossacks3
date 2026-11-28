unit GT004085FC;
interface
procedure dep_004085FC; stdcall;
implementation
procedure dep_004085FC; external 'gdi32.dll' name 'GetGlyphOutlineW';
end.
