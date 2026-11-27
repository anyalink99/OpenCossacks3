unit GB0053DAE0;
interface
type
TS8 = set of 0..7;
TVec4 = record X, Y, Z, W: Single; end;
TG = record
  Pad0: array[0..$8C-1] of Byte;
  F8C: TS8;
  Pad1: array[0..$B0-$8D-1] of Byte;
  FB0: Integer;
  FB4: Integer;
  Pad2: array[0..$131-$B8-1] of Byte;
  F131: Byte;
  F132: Byte;
  F133: Byte;
end;
PG = ^TG;
TC = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
TK = class(TObject)
  function dep_00890CCC: Integer;
end;
TF = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec4;
end;
TA = class(TObject)
  procedure dep_0053D3B8(Ctx: TC; B: TObject; C0, C1: Byte; const V1: TVec4; P: Pointer;
    const V2, V3, V4, V5: TVec4; X, Y, Z: Integer);
end;
TBase = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39(A, B: Integer; Ctx: TC); virtual;
end;
TV0053DAE0 = class(TBase)
  Pad0: array[0..$44-5] of Byte;
  F44: TK;
  Pad1: array[0..$A8-$48-1] of Byte;
  FA8: TA;
  FAC: TObject;
  FB0: Byte;
  FB1: Byte;
  Pad2: array[0..$B4-$B2-1] of Byte;
  FB4: TF;
  FB8: TS8;
  procedure V39(A, B: Integer; Ctx: TC); override;
  function dep_004C9D90: Integer;
  procedure sub_0053DAE0(Ctx: TC; S: Single);
end;
procedure dep_0088F35C(const G: TG; A, B: Integer);
procedure dep_0088F0F0(const G: TG; A: Byte);
procedure dep_0088F148(const G: TG; A: Byte);
procedure dep_0088F0E0(const G: TG; A: Byte; B: Boolean);
procedure dep_0088FB78(const G: TG; A, B: Byte);
implementation
procedure dep_0088F35C(const G: TG; A, B: Integer); begin end;
procedure dep_0088F0F0(const G: TG; A: Byte); begin end;
procedure dep_0088F148(const G: TG; A: Byte); begin end;
procedure dep_0088F0E0(const G: TG; A: Byte; B: Boolean); begin end;
procedure dep_0088FB78(const G: TG; A, B: Byte); begin end;
function TK.dep_00890CCC: Integer; begin Result := 0; end;
procedure TA.dep_0053D3B8(Ctx: TC; B: TObject; C0, C1: Byte; const V1: TVec4; P: Pointer;
    const V2, V3, V4, V5: TVec4; X, Y, Z: Integer); begin end;
procedure TBase.V0; begin end; procedure TBase.V1; begin end; procedure TBase.V2; begin end; procedure TBase.V3; begin end;
procedure TBase.V4; begin end; procedure TBase.V5; begin end; procedure TBase.V6; begin end; procedure TBase.V7; begin end;
procedure TBase.V8; begin end; procedure TBase.V9; begin end; procedure TBase.V10; begin end; procedure TBase.V11; begin end;
procedure TBase.V12; begin end; procedure TBase.V13; begin end; procedure TBase.V14; begin end; procedure TBase.V15; begin end;
procedure TBase.V16; begin end; procedure TBase.V17; begin end; procedure TBase.V18; begin end; procedure TBase.V19; begin end;
procedure TBase.V20; begin end; procedure TBase.V21; begin end; procedure TBase.V22; begin end; procedure TBase.V23; begin end;
procedure TBase.V24; begin end; procedure TBase.V25; begin end; procedure TBase.V26; begin end; procedure TBase.V27; begin end;
procedure TBase.V28; begin end; procedure TBase.V29; begin end; procedure TBase.V30; begin end; procedure TBase.V31; begin end;
procedure TBase.V32; begin end; procedure TBase.V33; begin end; procedure TBase.V34; begin end; procedure TBase.V35; begin end;
procedure TBase.V36; begin end; procedure TBase.V37; begin end; procedure TBase.V38; begin end;
procedure TBase.V39(A, B: Integer; Ctx: TC); begin end;
procedure TV0053DAE0.V39(A, B: Integer; Ctx: TC); begin end;
function TV0053DAE0.dep_004C9D90: Integer; begin Result := 0; end;
procedure TV0053DAE0.sub_0053DAE0(Ctx: TC; S: Single);
var B1, B2: Boolean; Mode1, Mode2: Integer; S1, S2: Byte;
begin
  if (FA8 <> nil) and (FAC <> nil) then
  begin
    Mode1 := Ctx.F64.FB0;
    Mode2 := Ctx.F64.FB4;
    dep_0088F35C(Ctx.F64^, $408, $1B02);
    if FB4.F18.W <> 1 then
    begin
      B2 := 2 in Ctx.F64.F8C;
      dep_0088F0F0(Ctx.F64^, 2);
      S1 := Ctx.F64.F131;
      S2 := Ctx.F64.F133;
      dep_0088FB78(Ctx.F64^, 6, 7);
    end;
    if 0 in FB8 then
    begin
      B1 := 4 in Ctx.F64.F8C;
      dep_0088F148(Ctx.F64^, 4);
    end;
    FA8.dep_0053D3B8(TC(Integer(Ctx) * 1), FAC, FB0, FB1, FB4.F18, nil, FB4.F18, FB4.F18, FB4.F18, FB4.F18, F44.dep_00890CCC, 0, 0);
    if 0 in FB8 then
      dep_0088F0E0(Ctx.F64^, 4, B1);
    if FB4.F18.W <> 1 then
    begin
      dep_0088F0E0(Ctx.F64^, 2, B2);
      dep_0088FB78(Ctx.F64^, S1, S2);
    end;
    dep_0088F35C(Ctx.F64^, $404, Mode1);
    dep_0088F35C(Ctx.F64^, $405, Mode2);
  end;
  if dep_004C9D90 > 0 then
    V39(0, dep_004C9D90 - 1, Ctx);
end;
end.
