unit GT004084DC;
interface
procedure dep_004084DC; stdcall;
implementation
procedure dep_004084DC; external 'gdi32.dll' name 'CreateBrushIndirect';
end.
