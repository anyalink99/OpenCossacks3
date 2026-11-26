unit GB004CA740;
interface
type
TA = record D: array[0..5] of Single; end;
TB = record D: array[0..3] of Single; end;
TM = record D: array[0..15] of Single; end;
TI = class(TObject)
  procedure w0; virtual;
  procedure w1; virtual;
  procedure w2; virtual;
  procedure w3; virtual;
  procedure w4; virtual;
  procedure w5; virtual;
  procedure w6; virtual;
  procedure w7; virtual;
  procedure w8; virtual;
  procedure w9; virtual;
  procedure w10; virtual;
  procedure w11; virtual;
  procedure w12; virtual;
  procedure w13; virtual;
  procedure w14; virtual;
  procedure w15; virtual;
  procedure w16; virtual;
  procedure w17; virtual;
  procedure w18; virtual;
  procedure w19; virtual;
  procedure w20; virtual;
  procedure w21; virtual;
  procedure w22; virtual;
  procedure v5C(var A: TA); virtual;
  procedure dep_004CC268(var C: TM);
end;
PIArr = ^TIArr;
TIArr = array[0..$FFFFF] of TI;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TP = class(TObject)
  procedure dep_004C4ED0(const B: TB);
  procedure dep_004C4DD8(const A: TA);
end;
TS = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TL;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  procedure v17; virtual;
  procedure v18; virtual;
  procedure v19; virtual;
  procedure v20; virtual;
  procedure v54(var B: TB); virtual;
  procedure sub_004CA740(P: TP);
end;
procedure dep_004C4F4C(var A: TA; const C: TM);
implementation
procedure TI.w0; begin end;
procedure TI.w1; begin end;
procedure TI.w2; begin end;
procedure TI.w3; begin end;
procedure TI.w4; begin end;
procedure TI.w5; begin end;
procedure TI.w6; begin end;
procedure TI.w7; begin end;
procedure TI.w8; begin end;
procedure TI.w9; begin end;
procedure TI.w10; begin end;
procedure TI.w11; begin end;
procedure TI.w12; begin end;
procedure TI.w13; begin end;
procedure TI.w14; begin end;
procedure TI.w15; begin end;
procedure TI.w16; begin end;
procedure TI.w17; begin end;
procedure TI.w18; begin end;
procedure TI.w19; begin end;
procedure TI.w20; begin end;
procedure TI.w21; begin end;
procedure TI.w22; begin end;

procedure TI.v5C(var A: TA); begin end;
procedure TI.dep_004CC268(var C: TM); begin end;
procedure TP.dep_004C4ED0(const B: TB); begin end;
procedure TP.dep_004C4DD8(const A: TA); begin end;
procedure TS.v0; begin end;
procedure TS.v1; begin end;
procedure TS.v2; begin end;
procedure TS.v3; begin end;
procedure TS.v4; begin end;
procedure TS.v5; begin end;
procedure TS.v6; begin end;
procedure TS.v7; begin end;
procedure TS.v8; begin end;
procedure TS.v9; begin end;
procedure TS.v10; begin end;
procedure TS.v11; begin end;
procedure TS.v12; begin end;
procedure TS.v13; begin end;
procedure TS.v14; begin end;
procedure TS.v15; begin end;
procedure TS.v16; begin end;
procedure TS.v17; begin end;
procedure TS.v18; begin end;
procedure TS.v19; begin end;
procedure TS.v20; begin end;

procedure TS.v54(var B: TB); begin end;
procedure dep_004C4F4C(var A: TA; const C: TM); begin end;
procedure TS.sub_004CA740(P: TP);
var A: TA; B: TB; C: TM; I: Integer;
begin
  v54(B);
  P.dep_004C4ED0(B);
  if F60 <> nil then
    for I := 0 to F60.FC - 1 do begin
      F60.F8^[I].v5C(A);
      F60.F8^[I].dep_004CC268(C);
      dep_004C4F4C(A, C);
      P.dep_004C4DD8(A);
    end;
end;
end.
