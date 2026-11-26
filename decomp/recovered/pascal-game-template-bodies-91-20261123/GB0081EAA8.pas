unit GB0081EAA8;
{$G+}
interface
uses GC0081EAA8;
type
TC0 = class(TObject)
  Pad: array[0..$66-4-1] of Byte;
  F66: Boolean;
end;
T190 = class(TObject)
  Pad: array[0..$80-4-1] of Byte;
  F80: Byte; F81: Byte;
  Pad1: array[0..$84-$82-1] of Byte;
  F84: Integer;
  Pad2: array[0..$C0-$88-1] of Byte;
  FC0: TC0;
  function dep_0085ABF8: Pointer;
end;
TR190 = record A, B: Integer; end;
PR190 = ^TR190;
T64 = class;
TOb = record
  Pad: array[0..$64-1] of Byte;
  F64: T64;
end;
POb = ^TOb;
T64 = class(TObject)
  function dep_0088F1A0: T190;
  procedure dep_0088F244(P: T190; var O: TOb);
end;
TX = class(TObject)
  Pad: array[0..$BD-4-1] of Byte;
  FBD: Boolean;
  Pad1: array[0..$190-$BE-1] of Byte;
  F190: T190;
  function dep_0081C014: Boolean;
  procedure sub_0081EAA8(O: POb; var A: Boolean; var B: Boolean; var C: Integer; var D: Byte; var E: Byte);
end;
procedure dep_004AFB6C(V: Cardinal); stdcall;
implementation
function T190.dep_0085ABF8: Pointer; begin Result := nil; end;
function T64.dep_0088F1A0: T190; begin Result := nil; end;
procedure T64.dep_0088F244(P: T190; var O: TOb); begin end;
function TX.dep_0081C014: Boolean; begin Result := False; end;
procedure dep_004AFB6C(V: Cardinal); stdcall; begin end;
procedure TX.sub_0081EAA8(O: POb; var A: Boolean; var B: Boolean; var C: Integer; var D: Byte; var E: Byte);
begin
  A := False;
  B := False;
  if (O.F64.dep_0088F1A0 = F190) and (F190.dep_0085ABF8 <> nil) then
  begin
    C := F190.F84;
    D := F190.F80;
    E := F190.F81;
    O.F64.dep_0088F244(F190, O^);
    A := True;
    if F190.FC0.F66 then
    begin
      dep_00902170($84C3);
      dep_004AFB6C($DE1);
      dep_00902170($84C0);
      B := True;
    end;
  end
  else if dep_0081C014 and FBD then
  begin
    dep_00902170($84C3);
    dep_004AFB6C($DE1);
    dep_00902170($84C0);
    B := True;
  end;
end;
end.
