unit GB0086CA14;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TGL = record A: array[0..7] of Byte; end;
PGL = ^TGL;
TCtx = class(TObject)
  Pad0: array[0..$64-$4-1] of Byte;
  F64: PGL;
end;
T1C = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TVec4;
end;
T18b = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: T1C;
end;
T18a = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18b;
end;
TR = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18a;
  procedure dep_004F00DC(C: TCtx);
  procedure dep_004F025C(C: TCtx);
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$D8-$4-1] of Byte;
  FD8: Single;
  Pad1: array[0..$E0-$DC-1] of Byte;
  FE0: Boolean;
  Pad2: array[0..$E4-$E1-1] of Byte;
  FE4: TVec4;
  Pad3: array[0..$240-$F4-1] of Byte;
  F240: Byte;
  Pad4: array[0..$244-$241-1] of Byte;
  F244: Single;
  F248: Boolean;
  procedure sub_0086CA14(C: TCtx; R: TR; Rc: TVec4; X, Y, W, H: Single);
end;
{$A8}
var dep_008FC430: ^Single;
procedure dep_0088F0F0(var G: TGL; B: Byte);
procedure dep_0088FB78(var G: TGL; A, B: Byte);
procedure dep_0088FC8C(var G: TGL; A, B: Integer);
procedure dep_004AFCA4(var C: TVec4); stdcall;
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFDFC(S, T: Single); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
procedure TR.dep_004F00DC(C: TCtx); begin end;
procedure TR.dep_004F025C(C: TCtx); begin end;
procedure dep_0088F0F0(var G: TGL; B: Byte); begin end;
procedure dep_0088FB78(var G: TGL; A, B: Byte); begin end;
procedure dep_0088FC8C(var G: TGL; A, B: Integer); begin end;
procedure dep_004AFCA4(var C: TVec4); stdcall; begin end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFDFC(S, T: Single); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TX.sub_0086CA14(C: TCtx; R: TR; Rc: TVec4; X, Y, W, H: Single);
var
  Col: TVec4;
  B: Boolean;
begin
  R.dep_004F00DC(C);
  B := F248 and (F240 <> 2);
  if B or (1 - dep_008FC430^ > FD8) then
  begin
    dep_0088F0F0(C.F64^, 2);
    dep_0088F0F0(C.F64^, 0);
    dep_0088FB78(C.F64^, 6, 7);
    dep_0088FC8C(C.F64^, $408, $1602);
    if FE0 then
      Col := FE4
    else
      Col := R.F18.F18.F1C.F18;
    if B then
      FD8 := FD8 * F244;
    Col.W := Col.W * FD8;
    dep_004AFCA4(Col);
  end
  else if FE0 then
  begin
    dep_0088FC8C(C.F64^, $408, $1602);
    dep_004AFCA4(FE4);
  end;
  dep_004AFC6C(7);
  dep_004AFDFC(0, 0);
  dep_004AFE7C(X, Y);
  dep_004AFDFC(0, -1);
  dep_004AFE7C(X, Y - H);
  dep_004AFDFC(1, -1);
  dep_004AFE7C(X + W, Y - H);
  dep_004AFDFC(1, 0);
  dep_004AFE7C(X + W, Y);
  dep_004AFCD4;
  R.dep_004F025C(C);
end;
end.
