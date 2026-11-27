unit GB00827814;
interface
type

TP = class;
TV = class(TObject)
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
  procedure V37(P: TP); virtual;
end;
TVArr = array[0..1000] of TV;
TL158 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: ^TVArr;
  FC: Integer;
end;
TL15C = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
end;
TG = class(TObject)
  Pad0: array[0..$81-5] of Byte;
  F81: Boolean;
  Pad1: array[0..$84-$82-1] of Byte;
  F84: Integer;
  function dep_0085ABF8: Integer;
  procedure dep_0085AB7C(B: Boolean);
end;
TH = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TG;
end;
TX = class;
TS = class(TObject)
  procedure dep_0088F244(G: TG; P: TP);
  procedure dep_0088F1B8(G: TG; P: TP; X: TX);
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TS;
  Pad1: array[0..$105-$68-1] of Byte;
  F105: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TH;
  Pad1: array[0..$158-$5C-1] of Byte;
  F158: TL158;
  F15C: TL15C;
  procedure sub_00827814(P: TP; F: Boolean);
end;
procedure dep_004A9254(A, B: Integer; C: TL15C; D: TL158);
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V18; begin end;
procedure TV.V19; begin end;
procedure TV.V20; begin end;
procedure TV.V21; begin end;
procedure TV.V22; begin end;
procedure TV.V23; begin end;
procedure TV.V24; begin end;
procedure TV.V25; begin end;
procedure TV.V26; begin end;
procedure TV.V27; begin end;
procedure TV.V28; begin end;
procedure TV.V29; begin end;
procedure TV.V30; begin end;
procedure TV.V31; begin end;
procedure TV.V32; begin end;
procedure TV.V33; begin end;
procedure TV.V34; begin end;
procedure TV.V35; begin end;
procedure TV.V36; begin end;
procedure TV.V37(P: TP); begin end;
function TG.dep_0085ABF8: Integer; begin Result := 0; end;
procedure TG.dep_0085AB7C(B: Boolean); begin end;
procedure TS.dep_0088F244(G: TG; P: TP); begin end;
procedure TS.dep_0088F1B8(G: TG; P: TP; X: TX); begin end;
procedure dep_004A9254(A, B: Integer; C: TL15C; D: TL158); begin end;
procedure TX.sub_00827814(P: TP; F: Boolean);
var
  V84: Integer;
  V81: Boolean;
  B: Integer;
  G: TG;
  I: Integer;
begin
  Self := Self;
  if F15C.F8 <= 0 then Exit;
  if F then begin
    B := F58.F190.dep_0085ABF8;
    G := F58.F190;
    V84 := G.F84;
    V81 := G.F81;
    if B <> 0 then P.F64.dep_0088F244(TG(Integer(G) * 1), TP(Integer(P) * 1));
  end else
    B := 0;
  P.F105 := True;
  if F15C.F8 > 1 then
    dep_004A9254(0, F15C.F8 - 1, F15C, F158);
  for I := F158.FC - 1 downto 0 do
    F158.F8^[I].V37(TP(Integer(P) * 1));
  P.F105 := False;
  if B <> 0 then begin
    G := F58.F190;
    G.F84 := V84;
    G.dep_0085AB7C(V81);
    P.F64.dep_0088F1B8(F58.F190, TP(Integer(P) * 1), Self);
  end;
end;
end.
