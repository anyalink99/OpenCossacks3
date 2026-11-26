unit GB00885958;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TPart = record
  RPos: TVec4;
  RDir: TVec4;
  R20: Single;
  R24: Single;
  R28: Single;
end;
PPart = ^TPart;
TPartArr = array[0..1000] of TPart;
PPartArr = ^TPartArr;
PVec4 = ^TVec4;
TP = class(TObject)
  procedure dep_004CA428(var V: TVec4);
end;
TX = class(TObject)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: PPartArr;
  Pad1: array[0..$44-$38-1] of Byte;
  F44: Integer;
  F48: Integer;
  Pad2: array[0..$50-$4C-1] of Byte;
  F50: Single;
  Pad3: array[0..$64-$54-1] of Byte;
  F64: Integer;
  Pad4: array[0..$74-$68-1] of Byte;
  F74: Single;
  procedure sub_00885958(P1: TP; N: Integer; Lo, Hi, Scale: Single);
end;
var
  dep_008FC98C: PVec4;
function dep_004A225C(X, Y, Z, W: Single): TVec4;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
procedure dep_004A3418(var V: TVec4);
procedure dep_004A35F4(var V: TVec4; S: Single);
function dep_004A238C(const A, B: TVec4): TVec4;
implementation
procedure TP.dep_004CA428(var V: TVec4); begin end;
function dep_004A225C(X, Y, Z, W: Single): TVec4; begin end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
procedure dep_004A3418(var V: TVec4); begin end;
procedure dep_004A35F4(var V: TVec4; S: Single); begin end;
function dep_004A238C(const A, B: TVec4): TVec4; begin end;
procedure TX.sub_00885958(P1: TP; N: Integer; Lo, Hi, Scale: Single);
var
  V: TVec4;
  Pos: TVec4;
  C: Integer;
begin
  if N < 0 then
    C := MaxInt
  else
    C := N;
  if P1 <> nil then
    P1.dep_004CA428(Pos)
  else
    Pos := dep_008FC98C^;
  while (F64 < F44) and (C > 0) do
  begin
    V := dep_004A225C(Random - 0.5, Random - 0.5, Random - 0.5, 0);
    dep_004A3418(V);
    dep_004A35F4(V, Random * (Hi - Lo) + Lo);
    Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; C := C; C := C; 
    P1 := TP(@F34^[F64]);
    PPart(P1)^.RPos := dep_004A238C(Pos, dep_004A21E8((Random * 2 - 1) * F74, (Random * 2 - 1) * F74, (Random * 2 - 1) * F74, 0));
    PPart(P1)^.RDir := V;
    PPart(P1)^.R24 := (Random * 0.5 + 0.5) * F48 * Scale;
    PPart(P1)^.R28 := PPart(P1)^.R24;
    PPart(P1)^.R20 := F50;
    Inc(F64);
    Dec(C);
  end;
end;
end.
