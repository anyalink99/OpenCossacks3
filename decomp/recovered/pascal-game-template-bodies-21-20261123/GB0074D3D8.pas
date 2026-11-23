unit GB0074D3D8;
interface
type
TV0074D3D8 = class;
TV0074D3D8 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  Pad1: array[0..107] of Byte;
  F84: AnsiString;
  function dep_0074D380: Integer;
  procedure sub_0074D3D8(const A: AnsiString);
end;
function dep_00710294(P0: Integer): Integer;
procedure dep_0083456C(P0: Integer; P1: Integer);
implementation
function TV0074D3D8.dep_0074D380: Integer;
begin Result := 0; end;
function dep_00710294(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_0083456C(P0: Integer; P1: Integer);
begin end;
procedure TV0074D3D8.sub_0074D3D8(const A: AnsiString);
var L0: Integer;
begin
  F84 := A;
  L0 := F14;
  if Pointer(L0) = nil then Exit;
  dep_0083456C(dep_00710294(L0), dep_0074D380);
end;
end.
