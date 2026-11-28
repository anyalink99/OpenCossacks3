unit GT004085DC;
interface
procedure dep_004085DC; stdcall;
implementation
procedure dep_004085DC; external 'gdi32.dll' name 'GetEnhMetaFileHeader';
end.
