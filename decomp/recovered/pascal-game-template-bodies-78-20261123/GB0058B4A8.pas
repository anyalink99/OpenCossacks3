unit GB0058B4A8;
interface
type
TVec3 = array[0..2] of Single;
TSt = set of 0..15;
TG = record
  Pad0: array[0..$8C-1] of Byte;
  F8C: TSt;
  Pad1: array[0..$114-$8E-1] of Byte;
  F114: Boolean;
end;
PG = ^TG;
TC = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TV0058B4A8 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  F19: Boolean;
  F1A: Boolean;
  F1B: Boolean;
  F1C: Single;
  function dep_00425DDC: Integer;
  function dep_0058B630(I: Integer): TItem;
  procedure sub_0058B4A8(Ctx: TC);
end;
procedure dep_0088EF90(const G: TG; B: Byte);
procedure dep_0088EFE8(const G: TG; B: Byte);
procedure dep_0088FAF8(const G: TG; B: Boolean);
procedure dep_0088F0E0(const G: TG; B: Byte; V: Boolean);
procedure dep_004A35D4(var V: TVec3; S: Single);
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
function TV0058B4A8.dep_00425DDC: Integer; begin Result := 0; end;
function TV0058B4A8.dep_0058B630(I: Integer): TItem; begin Result := nil; end;
procedure dep_0088EF90(const G: TG; B: Byte); begin end;
procedure dep_0088EFE8(const G: TG; B: Byte); begin end;
procedure dep_0088FAF8(const G: TG; B: Boolean); begin end;
procedure dep_0088F0E0(const G: TG; B: Byte; V: Boolean); begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TV0058B4A8.sub_0058B4A8(Ctx: TC);
var I: Integer; B4, B5, B6, B7: Boolean; V: TVec3; P: TItem;
begin
  if F18 then
  begin
    B4 := 14 in Ctx.F64.F8C;
    B5 := 0 in Ctx.F64.F8C;
    B6 := 8 in Ctx.F64.F8C;
    B7 := Ctx.F64.F114;
    dep_0088EF90(Ctx.F64^, 14);
    dep_0088EF90(Ctx.F64^, 0);
    dep_0088EFE8(Ctx.F64^, 8);
    dep_0088FAF8(Ctx.F64^, False);
    dep_004AFC6C(0);
    for I := 0 to dep_00425DDC - 1 do
    begin
      P := dep_0058B630(I);
      V[1] := Sin(P.F10);
      V[0] := Cos(P.F10) * Cos(P.FC);
      V[2] := Cos(P.F10) * Sin(P.FC);
      dep_004A35D4(V, F1C);
      dep_004AFC9C(P.F18, P.F1C, P.F20, P.F24);
      if F1A then
      begin
        if Random(10) > 0 then
          dep_004AFE9C(@V);
      end
      else
        dep_004AFE9C(@V);
    end;
    dep_004AFCD4;
    dep_0088FAF8(Ctx.F64^, B7);
    dep_0088F0E0(Ctx.F64^, 8, B6);
    dep_0088F0E0(Ctx.F64^, 0, B5);
    dep_0088F0E0(Ctx.F64^, 14, B4);
  end;
end;
end.
