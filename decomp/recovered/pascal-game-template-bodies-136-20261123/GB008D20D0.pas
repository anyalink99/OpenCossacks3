unit GB008D20D0;
interface
type
I58 = interface(IUnknown)
  procedure M3; stdcall;
  procedure M4; stdcall;
  procedure M5; stdcall;
  procedure M6; stdcall;
  procedure M7; stdcall;
  procedure M8; stdcall;
  procedure M9; stdcall;
  function M10(out X: Integer): HResult; stdcall;
  function M11(out Y: Integer): HResult; stdcall;
end;
I5C = interface(IUnknown)
  procedure M3; stdcall;
  procedure M4; stdcall;
  procedure M5; stdcall;
  procedure M6; stdcall;
  procedure M7; stdcall;
  procedure M8; stdcall;
  procedure M9; stdcall;
  procedure M10; stdcall;
  procedure M11; stdcall;
  procedure M12; stdcall;
  procedure M13; stdcall;
  procedure M14; stdcall;
  procedure M15; stdcall;
  procedure M16; stdcall;
  procedure M17; stdcall;
  procedure M18; stdcall;
  procedure M19; stdcall;
  procedure M20; stdcall;
  procedure M21; stdcall;
  procedure M22; stdcall;
  procedure M23; stdcall;
  procedure M24; stdcall;
  procedure M25; stdcall;
  procedure M26; stdcall;
  procedure M27; stdcall;
  procedure M28; stdcall;
  procedure M29; stdcall;
  procedure M30; stdcall;
  procedure M31; stdcall;
  procedure M32; stdcall;
  procedure M33; stdcall;
  procedure M34; stdcall;
  procedure M35; stdcall;
  procedure M36; stdcall;
  procedure M37; stdcall;
  procedure M38; stdcall;
  function M39(A, B, C, D: Integer): HResult; stdcall;
end;
TX = class(TObject)
  Pad: array[4..$2F] of Byte;
  F30, F34, F38, F3C: Integer;
  Pad40: array[$40..$57] of Byte;
  F58: I58;
  F5C: I5C;
  procedure sub_008D20D0;
end;
implementation
procedure TX.sub_008D20D0;
var X, Y: Integer;
begin
  if F58 <> nil then begin
    F58.M10(X);
    F58.M11(Y);
  end;
  if F5C <> nil then
    F5C.M39(F38, Integer((F34 - Trunc(F30 * Y / X)) div 2) + F3C, F30, Trunc(F30 * Y / X));
end;
end.
