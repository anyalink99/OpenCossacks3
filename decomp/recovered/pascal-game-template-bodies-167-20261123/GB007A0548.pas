unit GB007A0548;
interface
uses GC007A0548;
type
  TItem = class;
  TI14 = class
    Pad0: array[0..$10-5] of Byte;
    F10: Integer;
  end;
  TL3 = class
    function dep_00425DDC: Integer;
    function dep_007C00F0(I: Integer): TItem;
  end;
  TOb = class
    Pad0: array[0..$30-5] of Byte;
    F30: TL3;
    function dep_0078E2D4: Pointer;
  end;
  TQ = class
    procedure dep_0079211C;
  end;
  TL4 = class
    function dep_0079AC88(I: Integer): TQ;
  end;
  TItem = class(TObject)
    Pad0: array[0..15] of Byte;
    F14: TI14;
    Pad1: array[0..87] of Byte;
    F70: TVec;
    Pad2: array[0..39] of Byte;
    FA4: Boolean;
    Pad3: array[0..34] of Byte;
    FC8: Boolean;
    Pad4: array[0..14] of Byte;
    FD8: Integer;
    Pad5: array[0..7] of Byte;
    FE4: Integer;
    FE8: TVec;
    FF4: Single;
    FF8: TVec;
    Pad6: array[0..67] of Byte;
    F148: Integer;
    F14C: Single;
    F150: Boolean;
    Pad7: array[0..78] of Byte;
    F1A0: Boolean;
    procedure dep_007B26CC;
    procedure dep_007B3C28;
    procedure dep_00791DE8;
    function dep_007B4FA4(B: Byte): TVec;
    function dep_007B4F58(B: Byte): TVec;
    function dep_007B1F4C: Integer;
    function dep_007BEDC0(const C, D: TVec; var A, B: TVec; X: TItem): Boolean;
  end;
  TL1 = class(TObject)
    F4: TL4;
    F8: Boolean;
    Pad0: array[0..6] of Byte;
    F10: TOb;
    F14: Byte;
    procedure V0; virtual;
  procedure V1; virtual;
    procedure V8(X: TItem); virtual;
    procedure V3; virtual;
  procedure V4; virtual;
    procedure V14; virtual;
    function dep_0079AF6C: Integer;
    function dep_0079AF38(I: Integer): TItem;
    function dep_0079AF74(X: TItem): Integer;
    procedure dep_0079B074;
  end;
  TF4 = class
    F4: Integer;
    F8: Integer;
    Pad0: array[0..$50-$C-1] of Byte;
    F50: Boolean;
  end;
  TFC = class
    procedure dep_0085C838(A, B, C, D: Integer);
  end;
  TF = class
    F4: TF4;
    Pad0: array[0..3] of Byte;
    FC: TFC;
    procedure dep_0084DBF4(X: Pointer);
  end;
  TS = class(TObject)
    Pad0: array[0..47] of Byte;
    F34: TL1;
    F38: TF;
    Pad1: array[0..11] of Byte;
    F48: TL1;
    F4C: Integer;
    F50: Integer;
    F54: Integer;
    F58: Integer;
    F5C: Integer;
    function dep_0079F8A0(I: Integer): TItem;
    procedure dep_0079F948;
    procedure dep_0079FD94(X: TItem);
    function dep_0079FF4C(A, B: TItem; var P: TVec; C: Integer): Boolean;
    procedure Run(P: TL1);
  end;
procedure dep_0085C838(O: TObject; A, B, C, D: Integer);
function dep_0050DBF0(A, B: Single): Single;
function dep_004A6520(A: Single): Single;
function dep_004A64E4(A: Single): Single;
procedure dep_004A3A84(var V: TVec; const Axis: TVec; Angle: Single);
implementation
procedure dep_0085C838(O: TObject; A, B, C, D: Integer); begin end;
function dep_0050DBF0(A, B: Single): Single; begin Result := 0; end;
function dep_004A6520(A: Single): Single; begin Result := 0; end;
function dep_004A64E4(A: Single): Single; begin Result := 0; end;
procedure dep_004A3A84(var V: TVec; const Axis: TVec; Angle: Single); begin end;
function TL3.dep_00425DDC: Integer; begin Result := 0; end;
function TL3.dep_007C00F0(I: Integer): TItem; begin Result := nil; end;
function TOb.dep_0078E2D4: Pointer; begin Result := nil; end;
procedure TQ.dep_0079211C; begin end;
function TL4.dep_0079AC88(I: Integer): TQ; begin Result := nil; end;
procedure TItem.dep_007B26CC; begin end;
procedure TItem.dep_007B3C28; begin end;
procedure TItem.dep_00791DE8; begin end;
function TItem.dep_007B4FA4(B: Byte): TVec; begin end;
function TItem.dep_007B4F58(B: Byte): TVec; begin end;
function TItem.dep_007B1F4C: Integer; begin Result := 0; end;
function TItem.dep_007BEDC0(const C, D: TVec; var A, B: TVec; X: TItem): Boolean; begin Result := False; end;
procedure TL1.V0; begin end; procedure TL1.V1; begin end; procedure TL1.V8(X: TItem); begin end;
procedure TL1.V3; begin end; procedure TL1.V4; begin end; procedure TL1.V14; begin end;
function TL1.dep_0079AF6C: Integer; begin Result := 0; end;
function TL1.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
function TL1.dep_0079AF74(X: TItem): Integer; begin Result := 0; end;
procedure TL1.dep_0079B074; begin end;
procedure TFC.dep_0085C838(A, B, C, D: Integer); begin end;
procedure TF.dep_0084DBF4(X: Pointer); begin end;
function TS.dep_0079F8A0(I: Integer): TItem; begin Result := nil; end;
procedure TS.dep_0079F948; begin end;
procedure TS.dep_0079FD94(X: TItem); begin end;
function TS.dep_0079FF4C(A, B: TItem; var P: TVec; C: Integer): Boolean; begin Result := False; end;
procedure TS.Run(P: TL1);
var
  Y, X: Integer;
  Sel: TItem;
  CurIdx: Integer;
  BestV: Single;
  Flag: Boolean;
  P0, U, V, B, C, D: TVec;
  I: Integer;
  Cur: TItem;
begin
  for I := 0 to P.dep_0079AF6C - 1 do
  begin
    P.dep_0079AF38(I).F150 := False;
    P.dep_0079AF38(I).F1A0 := False;
    P.dep_0079AF38(I).dep_007B26CC;
  end;
  F34 := P;
  F34.F8 := False;
  if P.dep_0079AF6C < 1 then Exit;
  if (F38.F4 = nil) or F38.F4.F50 then
  begin
    F38.dep_0084DBF4(P.F10.dep_0078E2D4);
    Y := F38.F4.F4;
    X := F38.F4.F8;
    F38.FC.dep_0085C838(0, 0, X, Y);
    F38.F4.F50 := False;
  end;
  F4C := MaxInt;
  F54 := MaxInt;
  F50 := -MaxInt;
  F58 := -MaxInt;
  F5C := 1;
  F48.V14;
  for I := 0 to P.dep_0079AF6C - 1 do
  begin
    F48.V8(P.dep_0079AF38(I));
    P.dep_0079AF38(I).FD8 := -1;
  end;
  Flag := False;
  for I := 0 to F48.dep_0079AF6C - 1 do
    if not dep_0079F8A0(I).FC8 then
    begin
      Flag := True;
      Break;
    end;
  if not Flag then Exit;
  dep_0079F948;
  for I := 0 to F48.dep_0079AF6C - 1 do
  begin
    dep_0079F8A0(I).dep_007B3C28;
    Cur := dep_0079F8A0(I);
    Cur.dep_00791DE8;
    V := dep_0079F8A0(I).F70;
    dep_0079F8A0(I).FF4 := dep_004A6520(dep_0050DBF0(-V.X, -V.Z));
    if not dep_0079F8A0(I).FA4 then
      dep_0079F8A0(I).FE8 := dep_0079F8A0(I).dep_007B4FA4(F34.F14)
    else
      dep_0079F8A0(I).FE8 := dep_0079F8A0(I).dep_007B4F58(F34.F14);
    U := V;
    dep_004A3A84(U, dep_008F4A74, Pi / 2);
    dep_0079F8A0(I).FF8 := U;
    Cur.FE4 := Cur.F14.F10;
  end;
  for I := 0 to F34.F10.F30.dep_00425DDC - 1 do
    if (F48.dep_0079AF74(F34.F10.F30.dep_007C00F0(I)) = -1) and (F34.F10.F30.dep_007C00F0(I).F148 = 0) then
    begin
      F34.F10.F30.dep_007C00F0(I).dep_007B3C28;
      F48.V8(F34.F10.F30.dep_007C00F0(I));
      F34.F10.F30.dep_007C00F0(I).FD8 := 1;
    end;
  F48.dep_0079B074;
  BestV := -3.4e38;
  Sel := nil;
  for I := 0 to F48.dep_0079AF6C - 1 do
    if dep_0079F8A0(I).FC8 and (dep_0079F8A0(I).FD8 = -1) then
    begin
      Sel := dep_0079F8A0(I);
      Break;
    end;
  if Sel = nil then
    for I := 0 to F48.dep_0079AF6C - 1 do
      if (dep_0079F8A0(I).FD8 = -1) and (dep_0079F8A0(I).F14C > BestV) then
      begin
        BestV := dep_0079F8A0(I).F14C;
        Sel := dep_0079F8A0(I);
      end;
  P0 := Sel.F70;
  U := P0;
  dep_004A3A84(U, dep_008F4A74, Pi / 2);
  Sel.FD8 := 0;
  Sel.FF4 := dep_004A6520(dep_0050DBF0(-P0.X, -P0.Z));
  Sel.FF8 := U;
  dep_0079FD94(Sel);
  Flag := True;
  while Flag do
  begin
    Cur := nil;
    for I := 0 to F48.dep_0079AF6C - 1 do
      if dep_0079F8A0(I).FD8 = 0 then
      begin
        Cur := dep_0079F8A0(I);
        CurIdx := I;
        Break;
      end;
    if Cur = nil then
      for I := 0 to F48.dep_0079AF6C - 1 do
        if dep_0079F8A0(I).FC8 and (dep_0079F8A0(I).FD8 = -1) then
        begin
          Cur := dep_0079F8A0(I);
          CurIdx := I;
          Sel := Cur;
          P0 := Sel.F70;
          U := P0;
          dep_004A3A84(U, dep_008F4A74, Pi / 2);
          Break;
        end;
    if Cur = nil then
      for I := 0 to F48.dep_0079AF6C - 1 do
        if (dep_0079F8A0(I).FD8 = -1) and not dep_0079F8A0(I).FC8 then
        begin
          Cur := dep_0079F8A0(I);
          CurIdx := I;
          Sel := Cur;
          P0 := Sel.F70;
          U := P0;
          dep_004A3A84(U, dep_008F4A74, Pi / 2);
          Break;
        end;
    if (Cur = nil) or (Cur.dep_007B1F4C = 0) then Break;
    for I := 0 to F48.dep_0079AF6C - 1 do
      if (I <> CurIdx) and (dep_0079F8A0(I).dep_007B1F4C > 0) and (dep_0079F8A0(I).FD8 = -1) and not dep_0079F8A0(I).FC8 then
      begin
        V.X := -Sin(dep_004A64E4(Cur.FF4));
        V.Y := 0;
        V.Z := -Cos(dep_004A64E4(Cur.FF4));
        B.X := -Sin(dep_004A64E4(dep_0079F8A0(I).FF4));
        B.Y := 0;
        B.Z := -Cos(dep_004A64E4(dep_0079F8A0(I).FF4));
        if not Cur.FA4 then
          C := Cur.FE8
        else
          C := Cur.dep_007B4F58(F34.F14);
        if not dep_0079F8A0(I).FA4 then
          D := dep_0079F8A0(I).FE8
        else
          D := dep_0079F8A0(I).dep_007B4F58(F34.F14);
        if Cur.dep_007BEDC0(C, D, V, B, dep_0079F8A0(I)) then
        begin
          if dep_0079FF4C(dep_0079F8A0(I), Cur, P0, 0) then
            dep_0079F8A0(I).F150 := True;
          dep_0079F8A0(I).FD8 := 0;
        end;
      end;
    Cur.FD8 := 1;
    Flag := False;
    for I := 0 to F48.dep_0079AF6C - 1 do
      if dep_0079F8A0(I).FD8 < 1 then
      begin
        Flag := True;
        Break;
      end;
  end;
  F34.F8 := True;
  for I := P.dep_0079AF6C to F48.dep_0079AF6C - 1 do
    F48.F4.dep_0079AC88(I).dep_0079211C;
  F38.FC.dep_0085C838(F4C, F54, F50, F58);
end;
end.
