unit GB0064826C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR8 = record A, B: Integer; end;
TR = record D: Double; S: TR8; end;
TB = class(TObject)
  function dep_00573A00: Pointer;
  function dep_00573AD8: Pointer;
end;
TF = class(TObject)
  function dep_00573F58(I: Integer): TB;
end;
TE = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TF;
end;
TL = class(TObject)
  function dep_00572DF0(I: Integer): TE;
end;
TG4C = class(TObject)
  Pad0: array[0..$E0-5] of Byte;
  FE0: TR8;
  function dep_00710068: TL;
end;
TV = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890C7C(const V: TVec3);
  procedure dep_00890D00(const V: TVec3);
end;
TOb = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TV;
  F48: TV;
  F4C: TV;
  procedure v0; virtual; procedure v1; virtual; procedure v2; virtual; procedure v3; virtual;
  procedure v4; virtual; procedure v5; virtual; procedure v6; virtual; procedure v7; virtual;
  procedure v8; virtual; procedure v9; virtual; procedure v10; virtual; procedure v11; virtual;
  procedure v12(var R: TR); virtual;
  function dep_007C73FC: TE;
  function dep_004CC40C: Boolean;
  function dep_004CC3E4: Pointer;
  function dep_004CC458: Boolean;
  function dep_004CC430: Pointer;
  procedure dep_007C76B8(P: Pointer);
  procedure dep_007C6E28(P: Pointer; const V: TVec3; A1, A2, A3, A4, A5, A6, A7: Integer);
  procedure dep_007C8170;
end;
TGame = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TG4C;
  function dep_00706090(I: Integer): TOb;
end;
function dep_00705944: TGame;
procedure dep_004C4B00(P: Pointer);
procedure sub_0064826C(P8, PC, P10: Integer); stdcall;
implementation
function TB.dep_00573A00: Pointer; begin Result := nil; end;
function TB.dep_00573AD8: Pointer; begin Result := nil; end;
function TF.dep_00573F58(I: Integer): TB; begin Result := nil; end;
function TL.dep_00572DF0(I: Integer): TE; begin Result := nil; end;
function TG4C.dep_00710068: TL; begin Result := nil; end;
function TV.dep_00890D28: TVec3; begin end;
procedure TV.dep_00890C7C(const V: TVec3); begin end;
procedure TV.dep_00890D00(const V: TVec3); begin end;
procedure TOb.v0; begin end; procedure TOb.v1; begin end; procedure TOb.v2; begin end; procedure TOb.v3; begin end;
procedure TOb.v4; begin end; procedure TOb.v5; begin end; procedure TOb.v6; begin end; procedure TOb.v7; begin end;
procedure TOb.v8; begin end; procedure TOb.v9; begin end; procedure TOb.v10; begin end; procedure TOb.v11; begin end;
procedure TOb.v12(var R: TR); begin end;
function TOb.dep_007C73FC: TE; begin Result := nil; end;
function TOb.dep_004CC40C: Boolean; begin Result := False; end;
function TOb.dep_004CC3E4: Pointer; begin Result := nil; end;
function TOb.dep_004CC458: Boolean; begin Result := False; end;
function TOb.dep_004CC430: Pointer; begin Result := nil; end;
procedure TOb.dep_007C76B8(P: Pointer); begin end;
procedure TOb.dep_007C6E28(P: Pointer; const V: TVec3; A1, A2, A3, A4, A5, A6, A7: Integer); begin end;
procedure TOb.dep_007C8170; begin end;
function TGame.dep_00706090(I: Integer): TOb; begin Result := nil; end;
function dep_00705944: TGame; begin Result := nil; end;
procedure dep_004C4B00(P: Pointer); begin end;
procedure sub_0064826C(P8, PC, P10: Integer); stdcall;
var
  Q1: TVec3;
  Q2: TVec3;
  R: TR;
  E: TE;
  L: TF;
  O: TOb;
  B: TB;
begin B := B; B := B;
  O := dep_00705944.dep_00706090(P8);
  if O <> nil then begin
    if PC = 0 then E := O.dep_007C73FC
    else E := dep_00705944.F4C.dep_00710068.dep_00572DF0(PC);
    if E <> nil then L := E.F34 else L := nil;
    if L <> nil then B := L.dep_00573F58(P10) else B := nil;
    if B <> nil then begin with O do begin
      if dep_004CC40C then dep_004C4B00(dep_004CC3E4);
      if dep_004CC458 then dep_004C4B00(dep_004CC430);
      dep_007C76B8(B.dep_00573A00);
      Q1 := F48.dep_00890D28;
      Q2 := F4C.dep_00890D28;
      dep_007C6E28(B.dep_00573AD8, F44.dep_00890D28, 0, 0, 0, 0, 0, 0, 0);
      dep_007C8170;
      F48.dep_00890C7C(Q1);
      F4C.dep_00890D00(Q2);
      end;
      R.S := dep_00705944.F4C.FE0;
      R.D := 0.001;
      O.v12(R);
    end;
  end;
end;
end.
