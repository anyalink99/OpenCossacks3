unit GB006B3300;
interface
type
{$A1}
T5C = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
TC8 = class(TObject)
  procedure dep_0082EE04(A, B: Integer; C: Single);
end;
T71 = class(TObject)
  Pad0: array[0..$C8-$4-1] of Byte;
  FC8: TC8;
end;
T4C = class(TObject)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: T5C;
  function dep_007101F8: T71;
end;
TG = class(TObject)
  Pad0: array[0..$4C-$4-1] of Byte;
  F4C: T4C;
end;
{$A8}
function dep_00705944: TG;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
procedure sub_006B3300(X, Y: Integer; Z: Single); stdcall;
implementation
procedure TC8.dep_0082EE04(A, B: Integer; C: Single); begin end;
function T4C.dep_007101F8: T71; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin Result := False; end;
procedure sub_006B3300(X, Y: Integer; Z: Single); stdcall;
var
  A, B: Integer;
  XA: Integer absolute X;
  YA: Integer absolute Y;
begin
  if dep_00705944.F4C = nil then Exit;
  if dep_004A6B30(X, -dep_00705944.F4C.F5C.F8 div 2, dep_00705944.F4C.F5C.F8 div 2) and
     dep_004A6B30(Y, -dep_00705944.F4C.F5C.FC div 2, dep_00705944.F4C.F5C.FC div 2) then
  begin
    A := dep_00705944.F4C.F5C.F8 div 2 + X;
    B := dep_00705944.F4C.F5C.FC div 2 + -Y;
    dep_00705944.F4C.dep_007101F8.FC8.dep_0082EE04(A, B, Z);
  end;
end;
end.
