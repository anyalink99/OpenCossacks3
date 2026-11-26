unit GB00655694;
interface
type
TVec3 = record X, Y, Z: Single; end;
TRec = record D: Double; T: Double; end;
TPr = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
end;
TZ = class(TObject)
  function dep_00573A00: Integer;
  function dep_00573AD8: TPr;
end;
TY = class(TObject)
  function dep_00573F58(C: Integer): TZ;
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TY;
end;
TK = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890C7C(const V: TVec3);
  procedure dep_00890D00(const V: TVec3);
end;
TU = class(TObject)
  procedure dep_004C4B00;
end;
TOb = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TK;
  F4C: TK;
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
  procedure V12(const R: TRec); virtual;
  function dep_007C73FC: TX;
  function dep_004CC40C: Boolean;
  function dep_004CC3E4: TU;
  function dep_004CC458: Boolean;
  function dep_004CC430: TU;
  procedure dep_007C39A0;
  procedure dep_007CED58;
  procedure dep_007CED34;
  procedure dep_007C76B8(V: Integer);
  procedure dep_007C5368(V: Integer);
  procedure dep_007C5444(V: Integer);
  procedure dep_007C5958(V: Integer);
  procedure dep_007C5594(V: Integer);
  procedure dep_007C6464(V: Integer);
  procedure dep_007C6368(V: Integer);
  procedure dep_007C5640(V: Integer);
  procedure dep_007C5E44(V: Integer);
  procedure dep_007C5EC8(V: Integer);
  procedure dep_007C5F54(V: Integer);
  procedure dep_007C5FE8(V: Integer);
  procedure dep_007C63F0(V: Integer);
end;
TL = class(TObject)
  function dep_00572DF0(B: Integer): TX;
end;
TH = class(TObject)
  function dep_00710068: TL;
end;
TW = class(TObject)
  Pad0: array[0..$E0-5] of Byte;
  FE0: Double;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TH;
  function dep_00706090(A: Integer): TOb;
end;
TGW = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TW;
end;
function dep_00705944: TG;
procedure sub_00655694(A, B, C: Integer); stdcall;
implementation
function TZ.dep_00573A00: Integer; begin Result := 0; end;
function TZ.dep_00573AD8: TPr; begin Result := nil; end;
function TY.dep_00573F58(C: Integer): TZ; begin Result := nil; end;
function TK.dep_00890D28: TVec3; begin end;
procedure TK.dep_00890C7C(const V: TVec3); begin end;
procedure TK.dep_00890D00(const V: TVec3); begin end;
procedure TU.dep_004C4B00; begin end;
procedure TOb.V0; begin end;
procedure TOb.V1; begin end;
procedure TOb.V2; begin end;
procedure TOb.V3; begin end;
procedure TOb.V4; begin end;
procedure TOb.V5; begin end;
procedure TOb.V6; begin end;
procedure TOb.V7; begin end;
procedure TOb.V8; begin end;
procedure TOb.V9; begin end;
procedure TOb.V10; begin end;
procedure TOb.V11; begin end;
procedure TOb.V12(const R: TRec); begin end;
function TOb.dep_007C73FC: TX; begin Result := nil; end;
function TOb.dep_004CC40C: Boolean; begin Result := False; end;
function TOb.dep_004CC3E4: TU; begin Result := nil; end;
function TOb.dep_004CC458: Boolean; begin Result := False; end;
function TOb.dep_004CC430: TU; begin Result := nil; end;
procedure TOb.dep_007C39A0; begin end;
procedure TOb.dep_007CED58; begin end;
procedure TOb.dep_007CED34; begin end;
procedure TOb.dep_007C76B8(V: Integer); begin end;
procedure TOb.dep_007C5368(V: Integer); begin end;
procedure TOb.dep_007C5444(V: Integer); begin end;
procedure TOb.dep_007C5958(V: Integer); begin end;
procedure TOb.dep_007C5594(V: Integer); begin end;
procedure TOb.dep_007C6464(V: Integer); begin end;
procedure TOb.dep_007C6368(V: Integer); begin end;
procedure TOb.dep_007C5640(V: Integer); begin end;
procedure TOb.dep_007C5E44(V: Integer); begin end;
procedure TOb.dep_007C5EC8(V: Integer); begin end;
procedure TOb.dep_007C5F54(V: Integer); begin end;
procedure TOb.dep_007C5FE8(V: Integer); begin end;
procedure TOb.dep_007C63F0(V: Integer); begin end;
function TL.dep_00572DF0(B: Integer): TX; begin Result := nil; end;
function TH.dep_00710068: TL; begin Result := nil; end;
function TG.dep_00706090(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00655694(A, B, C: Integer); stdcall;
var V1, V2: TVec3; R: TRec; Z: TZ; O: TOb; T: TX; Y: TY;
begin
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  Z := Z;
  O := dep_00705944.dep_00706090(A);
  if O <> nil then
  begin
    if B = 0 then
      T := O.dep_007C73FC
    else
      T := dep_00705944.F4C.dep_00710068.dep_00572DF0(B);
    if T <> nil then
      Y := T.F34
    else
      Y := nil;
    if Y <> nil then
      Z := Y.dep_00573F58(C)
    else
      Z := nil;
    if Z <> nil then
    begin
      V1 := O.F48.dep_00890D28;
      V2 := O.F4C.dep_00890D28;
      if O.dep_004CC40C then
        O.dep_004CC3E4.dep_004C4B00;
      if O.dep_004CC458 then
        O.dep_004CC430.dep_004C4B00;
      O.dep_007C39A0;
      O.dep_007CED58;
      O.dep_007C76B8(Z.dep_00573A00);
    O.dep_007C5368(Z.dep_00573AD8.F20);
    O.dep_007C5444(Z.dep_00573AD8.F24);
    O.dep_007C5958(Z.dep_00573AD8.F50);
    O.dep_007C5594(Z.dep_00573AD8.F40);
    O.dep_007C6464(Z.dep_00573AD8.F1C);
    O.dep_007C6368(Z.dep_00573AD8.F3C);
    O.dep_007C5640(Z.dep_00573AD8.F44);
    O.dep_007C5E44(Z.dep_00573AD8.F2C);
    O.dep_007C5EC8(Z.dep_00573AD8.F30);
    O.dep_007C5F54(Z.dep_00573AD8.F34);
    O.dep_007C5FE8(Z.dep_00573AD8.F38);
    O.dep_007C63F0(Z.dep_00573AD8.F54);
      O.dep_007CED34;
      O.F48.dep_00890C7C(V1);
      O.F4C.dep_00890D00(V2);
      R.T := TGW(dep_00705944).F4C.FE0;
      R.D := 0.001;
      O.V12(R);
    end;
  end;
end;
end.
