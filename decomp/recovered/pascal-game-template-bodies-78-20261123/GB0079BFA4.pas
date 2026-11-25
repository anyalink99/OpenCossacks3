unit GB0079BFA4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TOb = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..199] of Byte;
  FE8: TVec3;
  function dep_00791F04(B: Byte): Single;
  function dep_00791F28: Single;
end;
TL = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TOb;
end;
TX = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TL;
  procedure sub_0079BFA4(const P, D: TVec3; Tag: Integer; var R1, R2: TVec3);
end;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
procedure dep_0050E688(const A, B, C: TVec3; var R: TVec3);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
implementation
function TOb.dep_00791F04(B: Byte): Single; begin Result := 0; end;
function TOb.dep_00791F28: Single; begin Result := 0; end;
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TOb; begin Result := nil; end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure dep_0050E688(const A, B, C: TVec3; var R: TVec3); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
procedure TX.sub_0079BFA4(const P, D: TVec3; Tag: Integer; var R1, R2: TVec3);
var W, H, Lo, Hi: Single; Dir, A, B: TVec3; I: Integer; O: TOb;
begin
  Dir := D;
  Hi := -3.4E38;
  Lo := 3.4E38;
  R1 := P;
  R2 := P;
  for I := 0 to F34.dep_0079AF6C - 1 do
    if F34.dep_0079AF38(I).F1C = Tag then begin
      O := F34.dep_0079AF38(I);
      W := O.dep_00791F04(0);
      H := O.dep_00791F28;
      dep_0050E688(dep_004A2338(O.FE8, dep_004A368C(Dir, -W / 2)), P, dep_004A368C(Dir, 1), A);
      dep_0050E688(dep_004A2338(O.FE8, dep_004A368C(Dir, W / 2)), P, dep_004A368C(Dir, -1), B);
      if dep_004A29D0(Dir, dep_004A2504(A, P)) < Lo then begin
        Lo := dep_004A29D0(Dir, dep_004A2504(A, P));
        R1 := A;
      end;
      if dep_004A29D0(Dir, dep_004A2504(B, P)) > Hi then begin
        Hi := dep_004A29D0(Dir, dep_004A2504(B, P));
        R2 := B;
      end;
    end;
end;
end.
