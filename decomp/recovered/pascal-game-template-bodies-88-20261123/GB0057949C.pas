unit GB0057949C;
interface
type
TOSWWin32Context = class(TObject)
  Pad0: array[0..$1D-5] of Byte;
  F1D: set of 0..7;
  Pad1: array[0..$4C-$1E-1] of Byte;
  F4C: Integer;
  Pad2: array[0..3] of Byte;
  F54: Pointer;
  procedure M11;
end;
procedure dep_00408784(H: Integer); stdcall;
implementation
procedure dep_00408784(H: Integer); stdcall; begin end;
procedure TOSWWin32Context.M11;
begin
  if (F54 = nil) and (F4C <> 0) and (0 in F1D) then
    dep_00408784(F4C);
end;
end.
