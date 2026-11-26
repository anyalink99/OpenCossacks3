unit GB004CBBA0;
interface
type
TX = class;
TW = class(TObject)
  procedure V00; virtual; procedure V01; virtual; procedure V02; virtual; procedure V03; virtual;
  procedure V04; virtual; procedure V05; virtual; procedure V06; virtual; procedure V07; virtual;
  procedure V08; virtual; procedure V09; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual; procedure V27; virtual;
  procedure V28; virtual; procedure V29; virtual; procedure V30; virtual; procedure V31; virtual;
  procedure V32(B: TX; P: Pointer); virtual;
end;
T5C = class(TObject)
  procedure dep_004CFD2C(B: TX);
end;
TD0089DD0C = class(TObject)
  constructor dep_0089DD0C;
  procedure dep_0089DF80(I: Integer; P: TX);
end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TObject;
  F5C: T5C;
  F60: TD0089DD0C;
  procedure U00; virtual; procedure U01; virtual; procedure U02; virtual; procedure U03; virtual;
  procedure U04; virtual; procedure U05; virtual; procedure U06; virtual; procedure U07; virtual;
  procedure U08; virtual; procedure U09; virtual; procedure U10; virtual; procedure U11; virtual;
  procedure U12; virtual; procedure U13; virtual; procedure U14; virtual; procedure U15; virtual;
  procedure U16; virtual; procedure U17; virtual; procedure U18; virtual; procedure U19; virtual;
  procedure U20; virtual; procedure U21; virtual; procedure U22; virtual; procedure U23; virtual;
  procedure U24; virtual; procedure U25; virtual; procedure U26; virtual; procedure U27; virtual;
  procedure U28; virtual; procedure U29; virtual; procedure U30; virtual; procedure U31; virtual;
  procedure U32; virtual; procedure U33; virtual; procedure U34; virtual; procedure U35; virtual;
  procedure U36; virtual; procedure U37; virtual; procedure U38; virtual; procedure U39; virtual;
  procedure U40; virtual; procedure U41; virtual;
  procedure U42; virtual;
  procedure dep_004C99B8;
  procedure dep_004CC470(P: T5C);
  procedure sub_004CBBA0(A: Integer; B: TX);
end;
var dep_0089D1DC: TD0089DD0CC;
implementation
procedure TW.V00; begin end; procedure TW.V01; begin end; procedure TW.V02; begin end; procedure TW.V03; begin end;
procedure TW.V04; begin end; procedure TW.V05; begin end; procedure TW.V06; begin end; procedure TW.V07; begin end;
procedure TW.V08; begin end; procedure TW.V09; begin end; procedure TW.V10; begin end; procedure TW.V11; begin end;
procedure TW.V12; begin end; procedure TW.V13; begin end; procedure TW.V14; begin end; procedure TW.V15; begin end;
procedure TW.V16; begin end; procedure TW.V17; begin end; procedure TW.V18; begin end; procedure TW.V19; begin end;
procedure TW.V20; begin end; procedure TW.V21; begin end; procedure TW.V22; begin end; procedure TW.V23; begin end;
procedure TW.V24; begin end; procedure TW.V25; begin end; procedure TW.V26; begin end; procedure TW.V27; begin end;
procedure TW.V28; begin end; procedure TW.V29; begin end; procedure TW.V30; begin end; procedure TW.V31; begin end;
procedure TW.V32(B: TX; P: Pointer); begin end;
procedure T5C.dep_004CFD2C(B: TX); begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TD0089DD0C.dep_0089DF80(I: Integer; P: TX); begin end;
procedure TX.U00; begin end; procedure TX.U01; begin end; procedure TX.U02; begin end; procedure TX.U03; begin end;
procedure TX.U04; begin end; procedure TX.U05; begin end; procedure TX.U06; begin end; procedure TX.U07; begin end;
procedure TX.U08; begin end; procedure TX.U09; begin end; procedure TX.U10; begin end; procedure TX.U11; begin end;
procedure TX.U12; begin end; procedure TX.U13; begin end; procedure TX.U14; begin end; procedure TX.U15; begin end;
procedure TX.U16; begin end; procedure TX.U17; begin end; procedure TX.U18; begin end; procedure TX.U19; begin end;
procedure TX.U20; begin end; procedure TX.U21; begin end; procedure TX.U22; begin end; procedure TX.U23; begin end;
procedure TX.U24; begin end; procedure TX.U25; begin end; procedure TX.U26; begin end; procedure TX.U27; begin end;
procedure TX.U28; begin end; procedure TX.U29; begin end; procedure TX.U30; begin end; procedure TX.U31; begin end;
procedure TX.U32; begin end; procedure TX.U33; begin end; procedure TX.U34; begin end; procedure TX.U35; begin end;
procedure TX.U36; begin end; procedure TX.U37; begin end; procedure TX.U38; begin end; procedure TX.U39; begin end;
procedure TX.U40; begin end; procedure TX.U41; begin end;
procedure TX.U42; begin end;
procedure TX.dep_004C99B8; begin end;
procedure TX.dep_004CC470(P: T5C); begin end;
procedure TX.sub_004CBBA0(A: Integer; B: TX);
var L: TD0089DD0C;
begin
  if F60 = nil then
    F60 := dep_0089D1DC.dep_0089DD0C;
  L := F60;
  if B.F58 <> nil then
    TW(B.F58).V32(B, nil);
  L.dep_0089DF80(A, B);
  B.F58 := Self;
  if B.F5C <> F5C then
    B.dep_004C99B8;
  B.dep_004CC470(F5C);
  if F5C <> nil then
    F5C.dep_004CFD2C(B);
  B.U42;
end;
end.
