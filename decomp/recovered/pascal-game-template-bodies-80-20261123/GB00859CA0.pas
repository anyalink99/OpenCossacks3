//859CA0 137 XLightShader.sub_00859CA0 TX.sub_00859CA0
unit GB00859CA0;
interface
type
T4 = class(TObject)
  procedure dep_004C0710(A, B: Integer);
end;
TItem = class(TObject)
  Pad0: array[0..$54-$4-1] of Byte;
  F54: Integer;
end;
T14 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TItem;
end;
{$A1}
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$14-$8-1] of Byte;
  F14: T14;
  Pad1: array[0..$1D-$18-1] of Byte;
  F1D: Boolean;
  Pad2: array[0..$31-$1E-1] of Byte;
  F31: Boolean;
  Pad3: array[0..$34-$32-1] of Byte;
  F34, F38, F3C, F40, F44, F48, F4C, F50, F54, F58, F5C: Integer;
  procedure sub_00859CA0(A, B: Integer);
end;
{$A8}
implementation
procedure T4.dep_004C0710(A, B: Integer); begin end;
function T14.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TX.sub_00859CA0(A, B: Integer);
var I: Integer;
begin
  F1D := False;
  F31 := False;
  F4.dep_004C0710(A, B);
  for I := 0 to F14.FC - 1 do
    F14.dep_0089DF30(I).F54 := -1;
  F34 := -1; F38 := -1; F3C := -1; F40 := -1; F44 := -1; F48 := -1;
  F4C := -1; F50 := -1; F54 := -1; F58 := -1; F5C := -1;
end;
end.
