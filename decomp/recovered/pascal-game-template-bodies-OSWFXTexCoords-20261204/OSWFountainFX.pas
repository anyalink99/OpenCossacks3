unit OSWFountainFX;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec2 = array[0..1] of Single;
TTex = array[0..3] of TVec2;
PTex = ^TTex;
TPart = record
  F0: Integer;
  F4, F8, FC: Single;
  Pad0: array[0..$28-$10-1] of Byte;
  F28: Single;
  Pad1: array[0..$34-$2C-1] of Byte;
  F34: Single;
  F38, F3C, F40, F44: Single;
  Pad2: array[0..$80-$48-1] of Byte;
end;
TPS = class(TObject)
  function dep_00879BB8(var P: TPart): Boolean;
  procedure dep_00879A7C(var P: TPart);
  function dep_00879BE8(var P: TPart): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$E7-5] of Byte;
  FE7: Byte;
  Pad1: array[0..$F4-$E8-1] of Byte;
  FF4, FF8, FFC: Single;
  Pad2: array[0..$118-$100-1] of Byte;
  F118: TPS;
  function dep_004CCB68: Single;
  procedure sub_0087AA58;
end;
function dep_004A6E64(X, A, B: Single): Single;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A2188(X, Y, Z: Single): TVec3;
procedure dep_004A328C(var V: TVec3);
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004A36AC(const V: TVec3; var R: TVec3; S: Single);
function dep_004A6410(A, B, C, D: Single): Single;
function dep_004A2B6C(X: Single): Single;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall;
procedure dep_004AFE04(P: Pointer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
const
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1) }
  FountainQuadTexCoords: TTex = ((0, 0), (1, 0), (1, 1), (0, 1));
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1) }
  FountainAtlasTexCoords: array[0..15] of TVec2 = (
    (0.5, 0.5), (1, 0.5), (1, 1), (0.5, 1),
    (0, 0.5), (0.5, 0.5), (0.5, 1), (0, 1),
    (0.5, 0), (1, 0), (1, 0.5), (0.5, 0.5),
    (0, 0), (0.5, 0), (0.5, 0.5), (0, 0.5));
implementation
function TPS.dep_00879BB8(var P: TPart): Boolean; begin Result := False; end;
procedure TPS.dep_00879A7C(var P: TPart); begin end;
function TPS.dep_00879BE8(var P: TPart): Boolean; begin Result := False; end;
function TX.dep_004CCB68: Single; begin Result := 0; end;
function dep_004A6E64(X, A, B: Single): Single; begin Result := 0; end;
procedure dep_004AFBBC(N: Cardinal; P: Pointer); stdcall; begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004A36AC(const V: TVec3; var R: TVec3; S: Single); begin end;
function dep_004A6410(A, B, C, D: Single): Single; begin Result := 0; end;
function dep_004A2B6C(X: Single): Single; begin Result := 0; end;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall; begin end;
procedure dep_004AFE04(P: Pointer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TX.sub_0087AA58;
var S, A: Single; P: TPart; M: array[0..15] of Single; R, U0, V, U, C1, C2, C3, C4: TVec3; T: PTex;
begin
  with P do with V do begin
    if not F118.dep_00879BB8(P) then Exit;
    A := dep_004A6E64(dep_004CCB68, 0, 1);
    dep_004AFBBC($BA6, @M);
    R := dep_004A2144(M[0], M[4], M[8]);
    U0 := dep_004A2144(M[1], M[5], M[9]);
    dep_004A328C(R);
    dep_004A328C(U0);
    dep_004AFC6C(7);
    repeat
      case FE7 of
        1: T := @FountainAtlasTexCoords[(F0 and 3) * 4];
      else
        T := @FountainQuadTexCoords;
      end;
      dep_004A36AC(R, V, F34 * 0.5);
      dep_004A36AC(U0, U, F34 * 0.5);
      S := dep_004A2B6C(dep_004A6410(FF4, FF8, dep_004A6E64(1 - F28, 0, 1), FFC));
      dep_004A36AC(V, V, S);
      dep_004A36AC(U, U, S);
      C1 := dep_004A2188(F4 - (X + U.X), F8 - (Y + U.Y), FC - (Z + U.Z));
      C2 := dep_004A2188(X - U.X + F4, Y - U.Y + F8, Z - U.Z + FC);
      C3 := dep_004A2188(X + U.X + F4, Y + U.Y + F8, Z + U.Z + FC);
      C4 := dep_004A2188(F4 - (X - U.X), F8 - (Y - U.Y), FC - (Z - U.Z));
      dep_004AFC9C(F38, F3C, F40, F28 * F44 * A);
      dep_004AFE04(@T^[0]);
      dep_004AFE9C(@C1);
      dep_004AFE04(@T^[1]);
      dep_004AFE9C(@C2);
      dep_004AFE04(@T^[2]);
      dep_004AFE9C(@C3);
      dep_004AFE04(@T^[3]);
      dep_004AFE9C(@C4);
      F118.dep_00879A7C(P);
    until not F118.dep_00879BE8(P);
    dep_004AFCD4;
  end;
end;
end.
