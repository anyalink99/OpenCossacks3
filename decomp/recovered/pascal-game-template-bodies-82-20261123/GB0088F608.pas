unit GB0088F608;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TMat = record A, B, C, D: TVec4; end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: array[0..1] of TMat;
  procedure sub_0088F608(Face: Integer; const V: TVec4);
end;
function dep_004A389C(const A, B: TVec4): Boolean;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
procedure dep_004AFD64(Face, PName: Cardinal; P: Pointer); stdcall;
implementation
function dep_004A389C(const A, B: TVec4): Boolean; begin Result := False; end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
procedure dep_004AFD64(Face, PName: Cardinal; P: Pointer); stdcall; begin end;
procedure TX.sub_0088F608(Face: Integer; const V: TVec4);
var I: Integer;
begin
  I := Face - $404;
  if not dep_004A389C(F14[I].A, V) then begin
    dep_004AFD64(Face, $1200, @V);
    dep_004A229C(F14[I].A, V);
  end;
end;
end.
