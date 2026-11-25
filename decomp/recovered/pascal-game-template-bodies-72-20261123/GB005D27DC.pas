unit GB005D27DC;
interface
type
TG = record X, Y, Z: Integer; end;
PG = ^TG;
TC = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
TV005D27DC = class(TObject)
  procedure sub_005D27DC(Ctx: TC; P3, T: Integer; B: Byte; H, W: Integer; S: Single);
end;
procedure dep_0088F8A8(const G: TG; A, B, C: Integer);
procedure dep_0088EF90(const G: TG; B: Byte);
procedure dep_0088EFE8(const G: TG; B: Byte);
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFDFC(A, B: Single); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
procedure dep_0088F8A8(const G: TG; A, B, C: Integer); begin end;
procedure dep_0088EF90(const G: TG; B: Byte); begin end;
procedure dep_0088EFE8(const G: TG; B: Byte); begin end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFDFC(A, B: Single); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TV005D27DC.sub_005D27DC(Ctx: TC; P3, T: Integer; B: Byte; H, W: Integer; S: Single);
begin
  dep_0088F8A8(Ctx.F64^, 0, T, P3);
  dep_0088EF90(Ctx.F64^, B);
  dep_004AFC6C(7);
  dep_004AFDFC(1, 0);
  dep_004AFE7C((1 + S) * (H * 0.5), (1 + S) * (-W * 0.5));
  dep_004AFDFC(1, 1);
  dep_004AFE7C((1 + S) * (H * 0.5), (1 + S) * (W * 0.5));
  dep_004AFDFC(0, 1);
  dep_004AFE7C((1 + S) * (-H * 0.5), (1 + S) * (W * 0.5));
  dep_004AFDFC(0, 0);
  dep_004AFE7C((1 + S) * (-H * 0.5), (1 + S) * (-W * 0.5));
  dep_004AFCD4;
  dep_0088F8A8(Ctx.F64^, 0, T, 0);
  dep_0088EFE8(Ctx.F64^, B);
end;
end.
