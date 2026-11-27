unit GB00732078;
interface
type
TSet = set of 0..7;
TAnim = class(TObject)
  procedure dep_005B3D2C;
  procedure dep_005B4544(N: Integer);
end;
TKey = class(TObject)
  F4: Single;
end;
PPtrs = ^TPtrs;
TPtrs = array[0..0] of Pointer;
TLst = class(TObject)
  F4: Integer;
  F8: PPtrs;
  FC: Integer;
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
  function dep_0089DF30(I: Integer): Pointer;
  procedure dep_0089DE54(I: Integer);
end;
TU = class(TObject)
  Pad0: array[4..$187] of Byte;
  F188, F18C: Integer;
  F190: TSet;
  procedure dep_007CA2D8;
end;
TLC = class(TObject)
  Pad0: array[4..$18F] of Byte;
  F190: TLst;
  Pad1: array[$194..$197] of Byte;
  F198: Integer;
  F19C: Boolean;
end;
TS = class(TObject)
  function dep_00710238: TLC;
  function dep_007182A0: Boolean;
end;
TX = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: Byte;
  Pad1: array[$1D..$6F] of Byte;
  F70: TS;
  Pad2: array[$74..$EF] of Byte;
  FF0: Boolean;
  FF1: Byte;
  Pad3: array[$F2..$F3] of Byte;
  FF4: TAnim;
  FF8: TLst;
  FFC: TLst;
  F100: Integer;
  Pad4: array[$104..$107] of Byte;
  F108: Double;
  Pad5: array[$110..$12B] of Byte;
  F12C: Integer;
  Pad6: array[$130..$132] of Byte;
  F133: Boolean;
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
  procedure dep_00734DF0(O: TObject);
  function dep_00735E30(O: TObject): Boolean;
  procedure dep_00737134(O: TObject);
  procedure dep_00737100(O: TObject);
  procedure dep_007333AC;
  procedure dep_00731E84;
  procedure sub_00732078;
end;
function dep_0086E054: Integer;
procedure dep_0086E040(N: Integer);
function dep_005B3D08: TAnim;
implementation
procedure TAnim.dep_005B3D2C; begin end;
procedure TAnim.dep_005B4544(N: Integer); begin end;
procedure TLst.V0; begin end;
procedure TLst.V1; begin end;
procedure TLst.V2; begin end;
procedure TLst.V3; begin end;
procedure TLst.V4; begin end;
procedure TLst.V5; begin end;
procedure TLst.V6; begin end;
procedure TLst.V7; begin end;
procedure TLst.V8; begin end;
procedure TLst.V9; begin end;
procedure TLst.V10; begin end;
procedure TLst.V11; begin end;
procedure TLst.V12; begin end;
procedure TLst.V13; begin end;
procedure TLst.V14; begin end;
procedure TLst.V15; begin end;
procedure TLst.V16; begin end;
procedure TLst.V17; begin end;
procedure TLst.V18; begin end;
function TLst.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
procedure TLst.dep_0089DE54(I: Integer); begin end;
procedure TU.dep_007CA2D8; begin end;
function TS.dep_00710238: TLC; begin Result := nil; end;
function TS.dep_007182A0: Boolean; begin Result := False; end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.dep_00734DF0(O: TObject); begin end;
function TX.dep_00735E30(O: TObject): Boolean; begin Result := False; end;
procedure TX.dep_00737134(O: TObject); begin end;
procedure TX.dep_00737100(O: TObject); begin end;
procedure TX.dep_007333AC; begin end;
procedure TX.dep_00731E84; begin end;
function dep_0086E054: Integer; begin Result := 0; end;
procedure dep_0086E040(N: Integer); begin end;
function dep_005B3D08: TAnim; begin Result := nil; end;
procedure TX.sub_00732078;
label L180, L23F, L281;
var
  L4: Integer;
  L5: Boolean;
  LC: TLC;
  L10: TLst;
  I: Integer;
  O: TObject;
  P: TAnim;
  S: string;
begin
    F12C := dep_0086E054;
    if FF1 = 3 then
    begin
      if F1C in [2..3] then
      begin
        for I := 0 to FF8.FC - 1 do
        begin
          O := FF8.dep_0089DF30(I);
          dep_00734DF0(O);
          TAnim(O).dep_005B3D2C;
        end;
        FF8.V18;
        dep_007333AC;
        if F133 then dep_00737134(FF4) else dep_00737100(FF4);
        FF0 := True;
      end
      else
      begin
        if dep_00735E30(FF4) then
        begin
          if F133 then dep_00737134(FF4) else dep_00737100(FF4);
          FF4 := dep_005B3D08;
        end;
        FF4.dep_005B4544(1200);
L180:
        FF0 := True;
        if FF8.FC > 0 then
        begin
          O := FF8.dep_0089DF30(0);
          FF8.dep_0089DE54(0);
          dep_00734DF0(O);
          P := TAnim(O);
          if not dep_00735E30(P) then P.dep_005B3D2C;
        end;
      end;
      if dep_00735E30(FF4) then
      begin
        P := dep_005B3D08;
        FF4 := P;
        P.dep_005B4544(1200);
      end;
    end
    else if FF1 = 2 then
    begin
      dep_007333AC;
      if dep_00735E30(FF4) then
      begin
        P := dep_005B3D08;
        FF4 := P;
        P.dep_005B4544(1200);
      end;
      FF0 := True;
    end
    else if FF1 = 1 then
    begin
L23F:
      FF0 := True;
      if FFC.FC > F100 then
      begin
        O := FFC.dep_0089DF30(F100);
        if F108 >= TKey(O).F4 then
        begin
          dep_00734DF0(O);
          Inc(F100);
        end;
      end;
    end;
L281:
    LC := F70.dep_00710238;
    LC.F198 := 0;
    L10 := LC.F190;
    L5 := LC.F19C;
    L4 := L10.FC;
    for I := L4 - 1 downto 0 do
    begin
      if L10.F8^[I] = nil then
      begin
        if (I > 0) and L5 then LC.F198 := I;
        Continue;
      end;
      O := L10.F8^[I];
      if 3 in TU(O).F190 then
      begin
        dep_0086E040(F12C + I);
        TU(O).dep_007CA2D8;
        TU(O).F18C := TU(O).F188;
        if 4 in TU(O).F190 then
          TU(O).F190 := TU(O).F190 - [3]
        else
          TU(O).F190 := [];
      end;
    end;
    if FF1 = 1 then
    begin
      if FFC.FC > F100 then
      begin
        O := FFC.dep_0089DF30(F100);
        if F108 >= TKey(O).F4 then goto L23F;
      end;
    end
    else if FF1 = 3 then
    begin
      if (F1C = 1) and (FF8.FC > 0) then goto L180;
      if (F1C <> 0) and F70.dep_007182A0 then V15;
    end;
    dep_00731E84;
    FF0 := False;
    Self := Self;
end;
end.
