unit GB004D200C;
//sym=TS.sub_004D200C
interface
type
TRect4 = record Left, Top, Right, Bottom: Integer; end;
PRect4 = ^TRect4;
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TM = array[0..15] of Single;
T5C = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TObject;
end;
T13C = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
  procedure dep_004CDD9C(const A: TRect4; B, C, D: Integer);
  procedure dep_004CDBDC;
  function dep_004CA480: PVec4;
end;
TS = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TM;
  F68: TM;
  FA8: Int64;
  FB0: TM;
  FF0: TVec4;
  F100: array[0..3] of Integer;
  Pad1: array[0..$13C-$110-1] of Byte;
  F13C: T13C;
  procedure sub_004D200C(const A: TRect4; B: Integer; R: PRect4);
end;
procedure dep_004AFD74(C: Cardinal); stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFEDC(X, Y, W, H: Double; V: Pointer); stdcall;
procedure dep_004AFBBC(C: Cardinal; P: Pointer); stdcall;
implementation
procedure T13C.dep_004CDD9C(const A: TRect4; B, C, D: Integer); begin end;
procedure T13C.dep_004CDBDC; begin end;
function T13C.dep_004CA480: PVec4; begin Result := nil; end;
procedure dep_004AFD74(C: Cardinal); stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFEDC(X, Y, W, H: Double; V: Pointer); stdcall; begin end;
procedure dep_004AFBBC(C: Cardinal; P: Pointer); stdcall; begin end;
procedure TS.sub_004D200C(const A: TRect4; B: Integer; R: PRect4);
begin
  dep_004AFD74($1701);
  dep_004AFD4C;
  if R <> nil then
    dep_004AFEDC((R.Left + R.Right) div 2, F100[3] - (R.Top + R.Bottom) div 2,
      Abs(R.Right - R.Left), Abs(R.Bottom - R.Top), @F100);
  dep_004AFBBC($BA7, @FB0);
  if F13C <> nil then
  begin
    F13C.dep_004CDD9C(A, F100[2], F100[3], B);
    dep_004AFBBC($BA7, @F28);
  end;
  dep_004AFD74($1700);
  dep_004AFD4C;
  if F13C <> nil then
  begin
    F13C.F5C.F4C := F13C;
    F13C.dep_004CDBDC;
    FF0 := F13C.dep_004CA480^;
  end;
  dep_004AFBBC($BA6, @F68);
end;
end.
