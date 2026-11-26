unit GB004D1F78;
{$G+}
interface
uses GC004D1F78;
type
TB = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
end;
TX = class(TObject)
  function dep_004D1F18(A: Integer; const R: TVec4; const G: TVec4; B: TB): Integer;
  function sub_004D1F78(A: Integer; B: TB; C: Single): Integer;
end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
implementation
function TX.dep_004D1F18(A: Integer; const R: TVec4; const G: TVec4; B: TB): Integer; begin Result := 0; end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
function TX.sub_004D1F78(A: Integer; B: TB; C: Single): Integer;
begin
  Result := dep_004D1F18(A, dep_004A21E8(0, C, 0, 0), dep_008F4AB4, B);
  B.FC := nil;
end;
end.
