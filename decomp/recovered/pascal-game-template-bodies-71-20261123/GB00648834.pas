unit GB00648834;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPt = record A, B: Single; end;
TO8 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TObject;
  procedure dep_0084DBF4(O: TObject);
end;
TOC = class(TObject)
  F4: TObject;
  F8: TO8;
  Pad0: array[0..3] of Byte;
  F10: TPt;
  F18: TPt;
  function dep_0085DDF0: Boolean;
  procedure dep_0085F618;
end;
TO4 = class(TObject)
  function dep_007D9374(const V: TVec3): TPt;
end;
TOD0 = class(TObject)
  F4: TO4;
  Pad0: array[0..3] of Byte;
  FC: TOC;
end;
TOA8 = class(TObject)
  function dep_0078E2D4: TObject;
end;
TW2 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TOA8;
  Pad1: array[0..35] of Byte;
  FD0: TOD0;
end;
TW1 = class(TObject)
  function dep_00705D48: Boolean;
  function dep_00705D38: TW2;
end;
function dep_00705944: TW1;
function dep_004A2188(X, Y, Z: Single): TVec3;
procedure sub_00648834(X1, Y1, Z1, X2, Y2, Z2: Single); stdcall;
implementation
procedure TO8.dep_0084DBF4(O: TObject); begin end;
function TOC.dep_0085DDF0: Boolean; begin Result := False; end;
procedure TOC.dep_0085F618; begin end;
function TO4.dep_007D9374(const V: TVec3): TPt; begin end;
function TOA8.dep_0078E2D4: TObject; begin Result := nil; end;
function TW1.dep_00705D48: Boolean; begin Result := False; end;
function TW1.dep_00705D38: TW2; begin Result := nil; end;
function dep_00705944: TW1; begin Result := nil; end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
procedure sub_00648834(X1, Y1, Z1, X2, Y2, Z2: Single); stdcall;
var P: TPt; V: TVec3;
begin
  if dep_00705944.dep_00705D48 then begin
    dep_00705944.dep_00705D38.FD0.FC.F4 := dep_00705944.dep_00705D38.FA8.dep_0078E2D4;
    dep_00705944.dep_00705D38.FD0.FC.F8.dep_0084DBF4(dep_00705944.dep_00705D38.FA8.dep_0078E2D4);
    dep_00705944.dep_00705D38.FD0.FC.F8.F10 := dep_00705944.dep_00705D38;
    V := dep_004A2188(X1, 0, Z1);
    P := dep_00705944.dep_00705D38.FD0.F4.dep_007D9374(V);
    dep_00705944.dep_00705D38.FD0.FC.F10 := P;
    V := dep_004A2188(X2, 0, Z2);
    P := dep_00705944.dep_00705D38.FD0.F4.dep_007D9374(V);
    dep_00705944.dep_00705D38.FD0.FC.F18 := P;
    if dep_00705944.dep_00705D38.FD0.FC.dep_0085DDF0 then dep_00705944.dep_00705D38.FD0.FC.dep_0085F618;
  end;
end;
end.
