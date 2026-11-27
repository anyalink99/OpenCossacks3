unit GB004CBFB4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TCtx = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TVec3;
  Pad1: array[0..$4C] of Byte;
  F61: Byte;
  F62: Byte;
end;
TObj = class(TObject)
  Pad0: array[0..$5F] of Byte;
  F64: Boolean;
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
  function V48: Boolean; virtual;
  procedure dep_004CBD38(C: TCtx);
  function dep_004CA638(const P: TVec3): Single;
end;
TObjArr = array[0..0] of TObj;
PObjArr = ^TObjArr;
TLst = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PObjArr;
end;
TD004AA724 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..3] of Byte;
  F10: Integer;
  constructor dep_004AA724;
  procedure dep_004AA7AC(V: Single);
end;
TD004AA724C = class of TD004AA724;
TD0089DD0C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PObjArr;
  FC: Integer;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  constructor dep_0089DD0C;
  procedure dep_0089DD90(O: TObj);
end;
TD0089DD0CC = class of TD0089DD0C;
TV004CBFB4 = class(TObject)
  Pad0: array[0..$5B] of Byte;
  F60: TLst;
  Pad1: array[0..$10] of Byte;
  F75: Byte;
  F76: Byte;
  procedure sub_004CBFB4(First, Last: Integer; Ctx: TCtx);
end;
var dep_004A8E2C: TD004AA724C; dep_0089D1DC: TD0089DD0CC;
procedure dep_004A9254(L, R: Integer; A: TD004AA724; B: TD0089DD0C);
implementation
procedure dep_004A9254(L, R: Integer; A: TD004AA724; B: TD0089DD0C); begin end;
procedure TObj.V0; begin end;
procedure TObj.V1; begin end;
procedure TObj.V2; begin end;
procedure TObj.V3; begin end;
procedure TObj.V4; begin end;
procedure TObj.V5; begin end;
procedure TObj.V6; begin end;
procedure TObj.V7; begin end;
procedure TObj.V8; begin end;
procedure TObj.V9; begin end;
procedure TObj.V10; begin end;
procedure TObj.V11; begin end;
procedure TObj.V12; begin end;
procedure TObj.V13; begin end;
procedure TObj.V14; begin end;
procedure TObj.V15; begin end;
procedure TObj.V16; begin end;
procedure TObj.V17; begin end;
function TObj.V48: Boolean; begin Result := False; end;
procedure TObj.dep_004CBD38(C: TCtx); begin end;
function TObj.dep_004CA638(const P: TVec3): Single; begin Result := 0; end;
constructor TD004AA724.dep_004AA724; begin end;
procedure TD004AA724.dep_004AA7AC(V: Single); begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TD0089DD0C.dep_0089DD90(O: TObj); begin end;
{$R-}
procedure TV004CBFB4.sub_004CBFB4(First, Last: Integer; Ctx: TCtx);
var I: Integer; L2: TD0089DD0C; L1: TD004AA724; S61, S62: Byte; O: TObj; A: PObjArr;
begin
  if F60 = nil then Exit;
  S62 := Ctx.F62;
  if F76 <> 0 then Ctx.F62 := F76;
  if First = Last then
  begin
    O := F60.F8[First];
    if O.F64 then O.dep_004CBD38(Ctx);
  end
  else if First < Last then
  begin
    S61 := Ctx.F61;
    if F75 <> 0 then Ctx.F61 := F75;
    case Ctx.F61 of
      1:
        begin
          A := F60.F8;
          for I := First to Last do
          begin
            O := A[I];
            if O.F64 then O.dep_004CBD38(Ctx);
          end;
        end;
      2..4:
        begin
          L1 := dep_004A8E2C.dep_004AA724;
          L2 := dep_0089D1DC.dep_0089DD0C;
          L1.F10 := Last + 1;
          L2.F14 := Last + 1;
          case Ctx.F61 of
            3:
              for I := First to Last do
              begin
                O := F60.F8[I];
                if O.F64 then
                  if not O.V48 then
                    O.dep_004CBD38(Ctx)
                  else
                  begin
                    L2.dep_0089DD90(O);
                    L1.dep_004AA7AC(O.dep_004CA638(Ctx.F8) + 1);
                  end;
              end;
            2:
              for I := First to Last do
              begin
                O := F60.F8[I];
                if O.F64 then
                begin
                  L2.dep_0089DD90(O);
                  L1.dep_004AA7AC(O.dep_004CA638(Ctx.F8) + 1);
                end;
              end;
            4:
              for I := First to Last do
              begin
                O := F60.F8[I];
                if O.F64 then
                begin
                  L2.dep_0089DD90(O);
                  L1.dep_004AA7AC(-1 - O.dep_004CA638(Ctx.F8));
                end;
              end;
          end;
          if L1.F8 > 0 then
          begin
            if L1.F8 > 1 then dep_004A9254(0, L1.F8 - 1, L1, L2);
            A := L2.F8;
            for I := L2.FC - 1 downto 0 do
              A[I].dep_004CBD38(Ctx);
          end;
          L2.Free;
          L1.Free;
        end;
    end;
    Ctx.F61 := S61;
  end;
  Ctx.F62 := S62;
end;
end.
