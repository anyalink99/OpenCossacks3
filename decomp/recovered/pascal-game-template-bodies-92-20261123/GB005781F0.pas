// symbol=GB005781F0.sub_005781F0 keep=@Outer
unit GB005781F0;
interface
type
  TObj = class(TObject)
    Pad0: array[0..$58-4-1] of Byte;
    F58: Integer;
    F5C: Integer;
  end;
  TFunc = function(A, B, C, D, E: Integer; P: Pointer): Integer; stdcall;
  PFunc = ^Integer;
var dep_008FCDD8: PFunc;
procedure Outer(Z: Integer; var V: Integer; W: Integer); stdcall;
implementation
procedure Outer(Z: Integer; var V: Integer; W: Integer); stdcall;
var H: Integer; O: TObj;
  procedure sub_005781F0;
  begin
    if TFunc(dep_008FCDD8^ + 0)(H, O.F58, O.F5C, 32, W, @V) = 0 then V := 0;
  end;
begin
  sub_005781F0;
end;
end.
