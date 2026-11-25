unit GB004CDBDC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TMat = array[0..15] of Single;
PMat = ^TMat;
TOb = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
end;
T58 = class(TObject)
  function dep_004CA154: PMat;
end;
TX = class;
TEv = procedure(Sender: TX) of object;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TOb;
  F4C: TOb;
  Pad1: array[0..$58-$50-1] of Byte;
  F58: T58;
  Pad2: array[0..$B4-$5C-1] of Byte;
  FB4: TX;
  FB8: TVec4;
  Pad3: array[0..$D8-$C8-1] of Byte;
  FD8: TEv;
  function dep_004CA480: PVec4;
  procedure dep_004CB884;
  procedure sub_004CDBDC;
end;
procedure dep_004A25C4(const A, B: TVec4; var C: TVec4);
procedure dep_004A3418(var V: TVec4);
procedure dep_004A4814(const V: TVec4; const M: TMat; var R: TVec4);
procedure dep_004AFEE4(EX, EY, EZ, CX, CY, CZ, UX, UY, UZ: Double); stdcall;
implementation
function T58.dep_004CA154: PMat; begin Result := nil; end;
function TX.dep_004CA480: PVec4; begin Result := nil; end;
procedure TX.dep_004CB884; begin end;
procedure dep_004A25C4(const A, B: TVec4; var C: TVec4); begin end;
procedure dep_004A3418(var V: TVec4); begin end;
procedure dep_004A4814(const V: TVec4; const M: TMat; var R: TVec4); begin end;
procedure dep_004AFEE4(EX, EY, EZ, CX, CY, CZ, UX, UY, UZ: Double); stdcall; begin end;
procedure TX.sub_004CDBDC;
var A, C, B: TVec4; M: TMat;
begin
  if Assigned(FD8) then
    FD8(Self)
  else begin
    if FB4 <> nil then begin
      A := FB4.dep_004CA480^;
      B := dep_004CA480^;
      dep_004A25C4(A, B, C);
      dep_004A3418(C);
      FB8 := C;
      dep_004AFEE4(B.X, B.Y, B.Z, A.X, A.Y, A.Z, F4C.F1C.X, F4C.F1C.Y, F4C.F1C.Z);
    end else begin
      M := F58.dep_004CA154^;
      B := dep_004CA480^;
      dep_004A4814(F48.F1C, M, A);
      FB8 := A;
      dep_004A4814(F4C.F1C, M, C);
      dep_004AFEE4(B.X, B.Y, B.Z, B.X + A.X, B.Y + A.Y, B.Z + A.Z, C.X, C.Y, C.Z);
    end;
    dep_004CB884;
  end;
end;
end.
