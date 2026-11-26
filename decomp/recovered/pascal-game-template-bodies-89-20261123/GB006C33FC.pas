unit GB006C33FC;
interface
type
TV3 = record X, Y, Z: Single; end;
TB = class(TObject) end;
TA = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TB;
end;
function dep_004A2144(A, B, C: Single): TV3;
function dep_00705944: TA;
procedure dep_004A9E98(O: TB; const V: TV3);
procedure sub_006C33FC(X, Y, Z: Single);
implementation
function dep_004A2144(A, B, C: Single): TV3; begin end;
function dep_00705944: TA; begin Result := nil; end;
procedure dep_004A9E98(O: TB; const V: TV3); begin end;
procedure sub_006C33FC(X, Y, Z: Single);
begin
  dep_004A9E98(dep_00705944.F58, dep_004A2144(Z, Y, X));
end;
end.
