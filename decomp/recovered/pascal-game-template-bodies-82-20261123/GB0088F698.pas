unit GB0088F698;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TLight = record Ambient, Diffuse, Specular, Position: TVec4; end;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: array[0..7] of TLight;
  procedure sub_0088F698(N: Integer; const P: TVec4);
end;
function dep_004A389C(const A: TVec4; const B: TVec4): Boolean;
procedure dep_004AFD64(L: Integer; N: Integer; P: Pointer); stdcall;
procedure dep_004A229C(var A: TVec4; const B: TVec4);
implementation
function dep_004A389C(const A: TVec4; const B: TVec4): Boolean; begin Result := False; end;
procedure dep_004AFD64(L: Integer; N: Integer; P: Pointer); stdcall; begin end;
procedure dep_004A229C(var A: TVec4; const B: TVec4); begin end;
procedure TX.sub_0088F698(N: Integer; const P: TVec4);
var I: Integer;
begin
  I := N - $404;
  if not dep_004A389C(F24[I].Diffuse, P) then begin
    dep_004AFD64(N, $1202, @P);
    dep_004A229C(F24[I].Diffuse, P);
  end;
end;
end.
