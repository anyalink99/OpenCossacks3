unit GB005B7F58;
interface
type
TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure dep_00427EC8(const Buf; Count: Integer);
  procedure dep_00427C84(const Offset: Int64);
end;
TD00404544C = class of TD00404544;
TNode = class(TObject)
  function dep_00895430(const S: string): TNode;
  procedure dep_008971C4(const N: string; const V: string);
  procedure dep_008970B0(const N: string; V: Integer);
  procedure dep_008957BC(V: Integer);
end;
TE = class(TNode)
  procedure dep_008983A4(L: TD00404544);
  procedure dep_00895878;
end;
TF = class(TObject)
  procedure dep_0089E038(O: TObject);
end;
TSub = class;
TSub = class(TObject)
  F4: string;
  F8: string;
  Pad0: array[0..$10-$C-1] of Byte;
  F10: Integer;
  F14: Byte;
  F15: Boolean;
  Pad1: array[0..1] of Byte;
  F18: Integer;
  F1C: Byte;
  F1D: Byte;
  Pad2: array[0..1] of Byte;
  F20: Integer;
  function dep_005B3980: TSub;
  procedure dep_005B3994(I: TObject);
end;
TItem = class(TObject)
  F4: TSub;
  F8: string;
  FC: string;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  Pad0: array[0..2] of Byte;
  F1C: Integer;
  F20: Integer;
  Pad1: Integer;
  F28: Double;
  F30: string;
  Pad2: Integer;
  F38: Double;
end;
TL = class(TObject)
  function dep_005B3408(Id: Integer): TItem;
  function dep_005B344C(I: TItem): TSub;
  function dep_005B35D8(Id: Integer): TItem;
  function dep_005B3634(Idx: Integer): TSub;
  procedure dep_005B3508(S: TSub);
  procedure dep_005B34BC(I: TItem);
  procedure dep_005B3494(I: TItem);
  function dep_005B35B8(Id: Integer): Integer;
  function dep_005B36B4: Integer;
end;
TR = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  function dep_005B3DE8: Integer;
  function dep_005B3DF8: Integer;
  function dep_005B3E14: Integer;
  function dep_005B3E30: Integer;
  function dep_005B3E40: Pointer;
  procedure dep_005B3E84(var Buf; Count: Integer);
  function dep_005B40A8: Boolean;
  function dep_005B40BC: Byte;
  function dep_005B40D0: Byte;
  function dep_005B415C: Integer;
  function dep_005B4194: string;
  function dep_005B419C: string;
end;
TP3 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Byte;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TF;
  Pad1: array[0..$74-$1C-1] of Byte;
  F74: TE;
  F78: Integer;
  F7C: TL;
  F80: Integer;
  Pad2: array[0..$90-$84-1] of Byte;
  F90: string;
  Pad3: Integer;
  F98: Integer;
  F9C: Integer;
  FA0: string;
  Pad4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  Pad5: Integer;
  FB8: Double;
  FC0: string;
  Pad6: array[0..$D4-$C4-1] of Byte;
  FD4: Boolean;
  Pad7: array[0..2] of Byte;
  FD8: Integer;
  FDC: Integer;
  FE0: Integer;
  procedure V0; virtual; abstract; procedure V1; virtual; abstract; procedure V2; virtual; abstract; procedure V3; virtual; abstract;
  procedure V4; virtual; abstract; procedure V5; virtual; abstract; procedure V6; virtual; abstract; procedure V7; virtual; abstract;
  procedure V8(B: Byte); virtual; abstract;
  procedure dep_005B72C8(const S: string);
  procedure dep_005B5CC8;
  procedure dep_005B58A4(A: Integer);
  function dep_005BAB04(Id: Integer): TObject;
  procedure sub_005B7F58(P1: TR; P3: TP3);
end;
var dep_00422CFC: TD00404544C;
function dep_0040FC6C(const D: Double): string;
function dep_0040FC84(const D: Double): string;

implementation
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.dep_00427EC8(const Buf; Count: Integer); begin end;
procedure TD00404544.dep_00427C84(const Offset: Int64); begin end;
function TNode.dep_00895430(const S: string): TNode; begin Result := nil; end;
procedure TNode.dep_008971C4(const N: string; const V: string); begin end;
procedure TNode.dep_008970B0(const N: string; V: Integer); begin end;
procedure TNode.dep_008957BC(V: Integer); begin end;
procedure TE.dep_008983A4(L: TD00404544); begin end;
procedure TE.dep_00895878; begin end;
procedure TF.dep_0089E038(O: TObject); begin end;
function TSub.dep_005B3980: TSub; begin Result := nil; end;
procedure TSub.dep_005B3994(I: TObject); begin end;
function TL.dep_005B3408(Id: Integer): TItem; begin Result := nil; end;
function TL.dep_005B344C(I: TItem): TSub; begin Result := nil; end;
function TL.dep_005B35D8(Id: Integer): TItem; begin Result := nil; end;
function TL.dep_005B3634(Idx: Integer): TSub; begin Result := nil; end;
procedure TL.dep_005B3508(S: TSub); begin end;
procedure TL.dep_005B34BC(I: TItem); begin end;
procedure TL.dep_005B3494(I: TItem); begin end;
function TL.dep_005B35B8(Id: Integer): Integer; begin Result := 0; end;
function TL.dep_005B36B4: Integer; begin Result := 0; end;
function TR.dep_005B3DE8: Integer; begin Result := 0; end;
function TR.dep_005B3DF8: Integer; begin Result := 0; end;
function TR.dep_005B3E14: Integer; begin Result := 0; end;
function TR.dep_005B3E30: Integer; begin Result := 0; end;
function TR.dep_005B3E40: Pointer; begin Result := nil; end;
procedure TR.dep_005B3E84(var Buf; Count: Integer); begin end;
function TR.dep_005B40A8: Boolean; begin Result := False; end;
function TR.dep_005B40BC: Byte; begin Result := 0; end;
function TR.dep_005B40D0: Byte; begin Result := 0; end;
function TR.dep_005B415C: Integer; begin Result := 0; end;
function TR.dep_005B4194: string; begin Result := ''; end;
function TR.dep_005B419C: string; begin Result := ''; end;
procedure TX.dep_005B72C8(const S: string); begin end;
procedure TX.dep_005B5CC8; begin end;
procedure TX.dep_005B58A4(A: Integer); begin end;
function TX.dep_005BAB04(Id: Integer): TObject; begin Result := nil; end;
function dep_0040FC6C(const D: Double): string; begin Result := ''; end;
function dep_0040FC84(const D: Double): string; begin Result := ''; end;
procedure TX.sub_005B7F58(P1: TR; P3: TP3);
var
  B5: Byte;
  B6: Boolean;
  LC: TD00404544;
  S10: string;
  S14: string;
  N18: TNode;
  D20: Double;
  D28: Double;
  I2C: Integer;
  B2D: Byte;
  I30: Integer;
  I34: Integer;
  I38: Integer;
  S3C: string;
  S40: string;
  S44: string;
  S48: string;
  P4C: TItem;
  P50: TItem;
  P54: TSub;
  B55: Byte;
  P5C: TObject;
  N60: TNode;
  I: Integer;
  X: Integer;
  Z0: Integer;
  Z1: Integer;
  Z2: Integer;
  Z3: Integer;
  PA: Pointer absolute P3;
  B5A: Byte absolute B5;
  B6A: Byte absolute B6;
begin
  try
    Z0 := Z0;
    Z1 := Z1;
    Z2 := Z2;
    Z3 := Z3;
    if P1.dep_005B3DE8 = 411 then
    begin
      F80 := P1.dep_005B3DF8;
      P1.dep_005B3E84(B55, 1);
      if (F80 <> 0) and (B55 = 0) then
      begin
dep_005B72C8(P1.dep_005B419C);
F90 := P1.dep_005B419C;
FA8 := P1.dep_005B415C;
FAC := P1.dep_005B415C;
FB0 := P1.dep_005B415C;
P1.dep_005B3E84(FB8, 8);
FC0 := P1.dep_005B419C;
I2C := P1.dep_005B415C;
while I2C <> 0 do
begin
  P4C := F7C.dep_005B3408(I2C);
  P1.dep_005B3E84(B2D, 1);
  P4C.F18 := B2D;
  P4C.F8 := P1.dep_005B419C;
  P4C.FC := P1.dep_005B419C;
  P4C.F30 := P1.dep_005B419C;
  P4C.F14 := P1.dep_005B415C;
  P4C.F1C := P1.dep_005B415C;
  P4C.F20 := P1.dep_005B415C;
  P1.dep_005B3E84(D20, 8);
  P4C.F28 := D20;
  P1.dep_005B3E84(D28, 8);
  P4C.F38 := D28;
  I2C := P1.dep_005B415C;
end;
I2C := P1.dep_005B415C;
while I2C <> 0 do
begin
  P54 := F7C.dep_005B344C(F7C.dep_005B3408(I2C));
  P54.F10 := P1.dep_005B415C;
  P54.F4 := P1.dep_005B419C;
  P54.F8 := P1.dep_005B419C;
  P54.F18 := P1.dep_005B415C;
  P54.F15 := P1.dep_005B40A8;
  P54.F14 := P1.dep_005B40BC;
  for I := 0 to P1.dep_005B415C - 1 do
    P54.dep_005B3994(F7C.dep_005B3408(P1.dep_005B415C));
  I2C := P1.dep_005B415C;
end;
        V8(14);
      end
      else if B55 = 2 then begin dep_005B5CC8; V8(18); end
      else if B55 = 3 then begin dep_005B5CC8; V8(19); end
      else if B55 = 4 then begin dep_005B5CC8; V8(15); end
      else if B55 = 5 then begin dep_005B5CC8; V8(16); end
      else begin dep_005B5CC8; V8(17); end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 409 then
    begin
      F80 := P1.dep_005B3DF8;
      P1.dep_005B3E84(B55, 1);
      if (F80 <> 0) and (B55 = 0) then
      begin
dep_005B72C8(P1.dep_005B419C);
F90 := P1.dep_005B419C;
FA8 := P1.dep_005B415C;
FAC := P1.dep_005B415C;
FB0 := P1.dep_005B415C;
P1.dep_005B3E84(FB8, 8);
FC0 := P1.dep_005B419C;
I2C := P1.dep_005B415C;
while I2C <> 0 do
begin
  P4C := F7C.dep_005B3408(I2C);
  P1.dep_005B3E84(B2D, 1);
  P4C.F18 := B2D;
  P4C.F8 := P1.dep_005B419C;
  P4C.FC := P1.dep_005B419C;
  P4C.F30 := P1.dep_005B419C;
  P4C.F14 := P1.dep_005B415C;
  P4C.F1C := P1.dep_005B415C;
  P4C.F20 := P1.dep_005B415C;
  P1.dep_005B3E84(D20, 8);
  P4C.F28 := D20;
  P1.dep_005B3E84(D28, 8);
  P4C.F38 := D28;
  I2C := P1.dep_005B415C;
end;
I2C := P1.dep_005B415C;
while I2C <> 0 do
begin
  P54 := F7C.dep_005B344C(F7C.dep_005B3408(I2C));
  P54.F10 := P1.dep_005B415C;
  P54.F4 := P1.dep_005B419C;
  P54.F8 := P1.dep_005B419C;
  P54.F18 := P1.dep_005B415C;
  P54.F15 := P1.dep_005B40A8;
  P54.F14 := P1.dep_005B40BC;
  for I := 0 to P1.dep_005B415C - 1 do
    P54.dep_005B3994(F7C.dep_005B3408(P1.dep_005B415C));
  I2C := P1.dep_005B415C;
end;
        V8(14);
      end
      else if B55 = 6 then V8(22)
      else if B55 = 3 then V8(21)
      else if B55 = 4 then V8(15)
      else if B55 = 5 then V8(16)
      else V8(20);
      Exit;
    end;
    if P1.dep_005B3DE8 = 413 then
    begin
      F98 := P1.dep_005B3DF8;
      P4C := F7C.dep_005B3408(F98);
      P54 := F7C.dep_005B344C(P4C);
      P1.dep_005B3E84(B2D, 1);
      P4C.F18 := B2D;
P54.F10 := P1.dep_005B415C;
P54.F4 := P1.dep_005B419C;
P54.F8 := P1.dep_005B419C;
P54.F18 := P1.dep_005B415C;
P54.F15 := P1.dep_005B40A8;
P54.F14 := P1.dep_005B40BC;
      V8(25);
      Exit;
    end;
    if P1.dep_005B3DE8 = 417 then
    begin
      I30 := P1.dep_005B3DF8;
      F98 := I30;
      F9C := I30;
      P4C := F7C.dep_005B35D8(F98);
      if P4C <> nil then
      begin
        if (P4C.F4 <> nil) and (P4C.F4.dep_005B3980 <> nil) then
          F9C := P4C.F4.dep_005B3980.F10
        else
          F9C := 0;
        B6 := P1.dep_005B40A8;
        if B6 then
        begin
          I30 := F7C.dep_005B35B8(F80);
          if (I30 >= 0) and (F7C.dep_005B3634(I30) = P4C.F4) then
            dep_005B58A4(0);
          F7C.dep_005B3508(P4C.F4);
        end
        else
        begin
          F7C.dep_005B34BC(P4C);
          if F9C = F80 then
          begin
            P5C := dep_005BAB04(F98);
            if P5C <> nil then
            begin
              F18.dep_0089E038(P5C);
              P5C.Free;
            end;
          end;
        end;
        for I := 0 to P1.dep_005B415C - 1 do
        begin
          P4C := F7C.dep_005B35D8(P1.dep_005B415C);
          P1.dep_005B3E84(B2D, 1);
          if P4C <> nil then
            P4C.F18 := B2D;
        end;
        V8(29);
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 438 then
    begin
      F98 := P1.dep_005B3DF8;
      if F98 <> F80 then
        Exit;
      F9C := P1.dep_005B415C;
      P4C := F7C.dep_005B35D8(F9C);
      if (P4C <> nil) and (P4C.F4 <> nil) and (P4C.F4.dep_005B3980 <> nil) and (P4C.F4.dep_005B3980.F10 = F80) then
      begin
        P5C := dep_005BAB04(F9C);
        if P5C <> nil then
        begin
          F18.dep_0089E038(P5C);
          P5C.Free;
        end;
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 415 then
    begin
      F98 := P1.dep_005B3DF8;
      P4C := F7C.dep_005B35D8(F98);
      if P4C <> nil then
      begin
        F7C.dep_005B34BC(P4C);
        F9C := P1.dep_005B415C;
        P50 := F7C.dep_005B35D8(Self.F9C);
        if (P50 <> nil) and (P50.F4 <> nil) then
          P50.F4.dep_005B3994(P4C);
        P1.dep_005B3E84(B2D, 1);
        P4C.F18 := B2D;
        V8(26);
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 419 then
    begin
      F98 := P1.dep_005B3DF8;
      P50 := F7C.dep_005B35D8(F98);
      if P50 <> nil then
      begin
        if P50.F4 <> nil then
          P50.F4.F1C := 1;
        for I := 0 to P1.dep_005B415C - 1 do
        begin
          I2C := P1.dep_005B415C;
          if I2C > 0 then
          begin
            P4C := F7C.dep_005B35D8(I2C);
            P1.dep_005B3E84(B2D, 1);
            if P4C <> nil then
              P4C.F18 := B2D;
          end
          else if P50.F4 <> nil then
            P50.F4.F20 := P1.dep_005B415C
          else
            P1.dep_005B415C;
        end;
        V8(27);
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 421 then
    begin
      F98 := P1.dep_005B3DF8;
      P50 := F7C.dep_005B3408(F98);
      if P50.F4 = nil then
        F7C.dep_005B344C(P50);
      P50.F4.F10 := P1.dep_005B415C;
      P50.F4.F4 := P1.dep_005B419C;
      P50.F4.F8 := P1.dep_005B419C;
      P50.F4.F18 := P1.dep_005B415C;
      P50.F4.F15 := P1.dep_005B40A8;
      P50.F4.F14 := P1.dep_005B40BC;
      for I := 0 to P1.dep_005B415C - 1 do
      begin
        X := P1.dep_005B415C;
        P4C := F7C.dep_005B35D8(X);
        P1.dep_005B3E84(B2D, 1);
        if P4C <> nil then
        begin
          P4C.F18 := B2D;
          P50.F4.dep_005B3994(P4C);
        end;
      end;
      V8(30);
      Exit;
    end;
    if P1.dep_005B3DE8 = 428 then
    begin
      F98 := P1.dep_005B3DF8;
      if P3 <> nil then
        P3.F14 := P1.dep_005B40D0;
      Exit;
    end;
    if P1.dep_005B3DE8 = 430 then
    begin
      S10 := P1.dep_005B419C;
      S14 := P1.dep_005B419C;
      LC := dep_00422CFC.dep_00404544;
      try
        I30 := P1.dep_005B415C;
        if I30 > 0 then
        begin
          LC.dep_00427EC8(PChar(P1.dep_005B3E40)[P1.F10], I30);
          LC.dep_00427C84(0);
          F74.dep_008983A4(LC);
        end
        else
          F74.dep_00895878;
        F74.dep_008971C4('core', S10);
        F74.dep_008971C4('data', S14);
        V8(38);
      finally
        LC.Free;
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 403 then
    begin
      F98 := P1.dep_005B415C;
      P4C := F7C.dep_005B35D8(F98);
      if P4C <> nil then
      begin
        P1.dep_005B3E84(B2D, 1);
        P4C.F18 := B2D;
        P4C.F8 := P1.dep_005B419C;
        P4C.FC := P1.dep_005B419C;
        P4C.F14 := P1.dep_005B415C;
        P4C.F1C := P1.dep_005B415C;
        P4C.F20 := P1.dep_005B415C;
        P1.dep_005B3E84(D20, 8);
        P4C.F28 := D20;
        P4C.F30 := P1.dep_005B419C;
        P1.dep_005B3E84(D28, 8);
        P4C.F38 := D28;
        if P4C.F10 = F80 then
        begin
          dep_005B72C8(P4C.F8);
          F90 := P4C.FC;
          FA8 := P4C.F14;
          FAC := P4C.F1C;
          FB0 := P4C.F20;
          FB8 := P4C.F28;
          FC0 := P4C.F30;
        end;
        V8(32);
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 422 then
    begin
      F98 := P1.dep_005B3DF8;
      S3C := P1.dep_005B419C;
      S40 := P1.dep_005B419C;
      S44 := P1.dep_005B419C;
      P1.dep_005B3E84(B2D, 1);
      I30 := P1.dep_005B415C;
      I34 := P1.dep_005B415C;
      I38 := P1.dep_005B415C;
      P1.dep_005B3E84(D20, 8);
      P1.dep_005B3E84(D28, 8);
      P4C := F7C.dep_005B3408(F98);
      P4C.F8 := S3C;
      P4C.FC := S40;
      P4C.F30 := S44;
      P4C.F10 := F98;
      P4C.F18 := B2D;
      P4C.F14 := I30;
      P4C.F1C := I34;
      P4C.F20 := I38;
      P4C.F28 := D20;
      P4C.F38 := D28;
      if FD4 then
        if (FD8 = 0) and (FDC = 0) then
          dep_005B5CC8
        else
          FE0 := 422;
      V8(33);
      Exit;
    end;
    if P1.dep_005B3DE8 = 436 then
    begin
      F98 := P1.dep_005B3DF8;
      S3C := P1.dep_005B419C;
      S40 := P1.dep_005B419C;
      S44 := P1.dep_005B419C;
      P1.dep_005B3E84(B2D, 1);
      I30 := P1.dep_005B415C;
      I34 := P1.dep_005B415C;
      I38 := P1.dep_005B415C;
      P1.dep_005B3E84(D20, 8);
      P1.dep_005B3E84(D28, 8);
      P4C := F7C.dep_005B3408(F98);
      P4C.F8 := S3C;
      P4C.FC := S40;
      P4C.F30 := S44;
      P4C.F18 := B2D;
      P4C.F14 := I30;
      P4C.F1C := I34;
      P4C.F20 := I38;
      P4C.F28 := D20;
      P4C.F38 := D28;
      V8(35);
      Exit;
    end;
    if P1.dep_005B3DE8 = 423 then
    begin
      F98 := P1.dep_005B3DF8;
      P4C := F7C.dep_005B35D8(F98);
      V8(34);
      F7C.dep_005B3494(P4C);
      Exit;
    end;
    if P1.dep_005B3DE8 = 407 then
    begin
      F98 := P1.dep_005B3DF8;
      F9C := P1.dep_005B3E14;
      FA0 := P1.dep_005B419C;
      if F98 <> F80 then
        V8(23);
      Exit;
    end;
    if P1.dep_005B3DE8 = 405 then
    begin
      F98 := P1.dep_005B3DF8;
      F9C := P1.dep_005B3E14;
      FA0 := P1.dep_005B419C;
      if F98 <> F80 then
        V8(24);
      Exit;
    end;
    if P1.dep_005B3DE8 = 444 then
    begin
      F98 := P1.dep_005B3DF8;
      F9C := P1.dep_005B3E14;
      try
        LC := dep_00422CFC.dep_00404544;
        F78 := P1.dep_005B415C;
        LC.dep_00427EC8(PChar(P1.dep_005B3E40)[P1.F10], P1.dep_005B3E30);
        LC.dep_00427C84(0);
        F74.dep_008983A4(LC);
        if F98 <> F80 then
          V8(37);
      finally
        LC.Free;
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 425 then
    begin
      S48 := P1.dep_005B419C;
      if P1.dep_005B40A8 then
        V8(12)
      else
        V8(13);
      Exit;
    end;
    if P1.dep_005B3DE8 = 432 then
    begin
      F98 := P1.dep_005B3DF8;
      P50 := F7C.dep_005B35D8(F98);
      if (P50 <> nil) and (P50.F4 <> nil) then
      begin
        P50.F4.F1D := 1;
        P1.dep_005B3E84(D20, 8);
        for I := 0 to P1.dep_005B415C - 1 do
        begin
          P4C := F7C.dep_005B35D8(P1.dep_005B415C);
          if P4C <> nil then
            P4C.F14 := P1.dep_005B415C;
        end;
        V8(28);
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 434 then
    begin
      F74.dep_00895878;
      B5 := P1.dep_005B40BC;
      while B5 > 0 do
      begin
        I30 := Integer(F74.dep_00895430('*'));
        TNode(I30).dep_008971C4('nick', P1.dep_005B419C);
        TNode(I30).dep_008971C4('country', P1.dep_005B419C);
        TNode(I30).dep_008970B0('score', P1.dep_005B415C);
        TNode(I30).dep_008970B0('games', P1.dep_005B415C);
        TNode(I30).dep_008970B0('wins', P1.dep_005B415C);
        P1.dep_005B3E84(D20, 8);
        TNode(I30).dep_008971C4('lasttime', dep_0040FC6C(D20));
        if B5 > 1 then
          TNode(I30).dep_008970B0('lanid', P1.dep_005B415C);
        B5 := P1.dep_005B40BC;
      end;
      V8(36);
      Exit;
    end;
    if P1.dep_005B3DE8 = 445 then
    begin
      try
        LC := dep_00422CFC.dep_00404544;
        F98 := P1.dep_005B3DF8;
        F9C := P1.dep_005B3E14;
        I30 := P1.dep_005B415C;
        if I30 > 0 then
        begin
          LC.dep_00427EC8(PChar(P1.dep_005B3E40)[P1.F10], I30);
          LC.dep_00427C84(0);
          F74.dep_008983A4(LC);
        end
        else
          F74.dep_00895878;
        V8(42);
      finally
        LC.Free;
      end;
      Exit;
    end;
    if P1.dep_005B3DE8 = 446 then
    begin
      F98 := P1.dep_005B3DF8;
      F9C := P1.dep_005B3E14;
      V8(43);
      Exit;
    end;
    if P1.dep_005B3DE8 = 448 then
    begin
      FE0 := 448;
      Exit;
    end;
    if P1.dep_005B3DE8 = 401 then
    begin
      F98 := P1.dep_005B3DF8;
      F9C := P1.dep_005B3E14;
      if F98 <> 0 then
      begin
        P1.dep_005B3E84(D28, 8);
        P4C := F7C.dep_005B35D8(F98);
        if P4C <> nil then
          P4C.F38 := D28;
      end
      else
        for I := 0 to P1.dep_005B415C - 1 do
        begin
          P4C := F7C.dep_005B35D8(P1.dep_005B415C);
          P1.dep_005B3E84(D28, 8);
          if P4C <> nil then
            P4C.F38 := D28;
        end;
      V8(44);
      Exit;
    end;
    if P1.dep_005B3DE8 = 451 then
    begin
      F74.dep_00895878;
      N18 := F74.dep_00895430('friends');
      N18.dep_008970B0('total', P1.dep_005B415C);
      N18 := N18.dep_00895430('rows');
      B5 := P1.dep_005B40BC;
      while B5 > 0 do
      begin
        I30 := Integer(N18.dep_00895430('*'));
        TNode(I30).dep_008970B0('friend', P1.dep_005B415C);
        TNode(I30).dep_008970B0('status', P1.dep_005B415C);
        TNode(I30).dep_008971C4('nick', P1.dep_005B419C);
        B5 := P1.dep_005B40BC;
      end;
      V8(45);
      Exit;
    end;
    if P1.dep_005B3DE8 = 455 then
    begin
      F74.dep_00895878;
      N18 := F74.dep_00895430('chats');
      I30 := P1.dep_005B415C;
      if I30 = 0 then
      begin
        B5 := P1.dep_005B40BC;
        while B5 > 0 do
        begin
          I30 := Integer(N18.dep_00895430('*'));
          TNode(I30).dep_008970B0('senid', P1.dep_005B415C);
          TNode(I30).dep_008971C4('nick', P1.dep_005B419C);
          TNode(I30).dep_008970B0('count', P1.dep_005B415C);
          B5 := P1.dep_005B40BC;
        end;
      end
      else
      begin
        N18.dep_008970B0('total', P1.dep_005B415C);
        N18 := N18.dep_00895430('rows');
        B5 := P1.dep_005B40BC;
        while B5 > 0 do
        begin
          I30 := Integer(N18.dep_00895430('*'));
          TNode(I30).dep_008970B0('id', P1.dep_005B415C);
          TNode(I30).dep_008970B0('senid', P1.dep_005B415C);
          TNode(I30).dep_008970B0('recid', P1.dep_005B415C);
          TNode(I30).dep_008971C4('mess', P1.dep_005B4194);
          P1.dep_005B3E84(D20, 8);
          TNode(I30).dep_008971C4('sent', dep_0040FC84(D20));
          TNode(I30).dep_008970B0('stat', P1.dep_005B415C);
          B5 := P1.dep_005B40BC;
        end;
      end;
      V8(46);
      Exit;
    end;
    if P1.dep_005B3DE8 = 460 then
    begin
      F74.dep_00895878;
      N18 := F74.dep_00895430('clans');
      N18.dep_008970B0('total', P1.dep_005B415C);
      N18 := N18.dep_00895430('rows');
      B5 := P1.dep_005B40BC;
      while B5 > 0 do
      begin
        I30 := Integer(N18.dep_00895430('*'));
        TNode(I30).dep_008970B0('id', P1.dep_005B415C);
        TNode(I30).dep_008970B0('userid', P1.dep_005B415C);
        TNode(I30).dep_008971C4('clname', P1.dep_005B419C);
        TNode(I30).dep_008970B0('status', P1.dep_005B415C);
        TNode(I30).dep_008970B0('score', P1.dep_005B415C);
        P1.dep_005B3E84(D20, 8);
        TNode(I30).dep_008971C4('owned', dep_0040FC84(D20));
        B5 := P1.dep_005B40BC;
      end;
      V8(47);
      Exit;
    end;
    if P1.dep_005B3DE8 = 465 then
    begin
      F74.dep_00895878;
      N18 := F74.dep_00895430('members');
      I30 := P1.dep_005B415C;
      N18.dep_008970B0('total', I30);
      N18 := N18.dep_00895430('rows');
      B5 := P1.dep_005B40BC;
      while B5 > 0 do
      begin
        N60 := N18.dep_00895430('*');
        N60.dep_008970B0('id', P1.dep_005B415C);
        N60.dep_008970B0('clanid', P1.dep_005B415C);
        N60.dep_008970B0('userid', P1.dep_005B415C);
        P1.dep_005B3E84(D20, 8);
        N60.dep_008971C4('accept', dep_0040FC84(D20));
        if I30 > 0 then
        begin
          N60.dep_008971C4('clname', P1.dep_005B419C);
          N60.dep_008971C4('nick', P1.dep_005B419C);
        end;
        B5 := P1.dep_005B40BC;
      end;
      V8(48);
      Exit;
    end;
    if P1.dep_005B3DE8 = 469 then
    begin
      F74.dep_00895878;
      B5 := P1.dep_005B40BC;
      if B5 > 0 then
      begin
        N18 := F74.dep_00895430('admins');
        N18.dep_008970B0('id', P1.dep_005B415C);
        N18.dep_008970B0('userid', P1.dep_005B415C);
        N18.dep_008970B0('status', P1.dep_005B415C);
      end;
      V8(49);
      Exit;
    end;
    if P1.dep_005B3DE8 = 477 then
    begin
      F74.dep_00895878;
      N18 := F74.dep_00895430('stats');
      B5 := P1.dep_005B40BC;
      for I := 0 to B5 - 1 do
        N18.dep_00895430('*').dep_008957BC(P1.dep_005B415C);
      V8(50);
      Exit;
    end;
    if P1.dep_005B3DE8 = 481 then
    begin
      for I := F7C.dep_005B36B4 - 1 downto 0 do
        F7C.dep_005B3508(F7C.dep_005B3634(I));
      I2C := P1.dep_005B415C;
      while I2C <> 0 do
      begin
        P54 := F7C.dep_005B344C(F7C.dep_005B3408(I2C));
        P54.F10 := P1.dep_005B415C;
        P54.F4 := P1.dep_005B419C;
        P54.F8 := P1.dep_005B419C;
        P54.F18 := P1.dep_005B415C;
        P54.F15 := P1.dep_005B40A8;
        P54.F14 := P1.dep_005B40BC;
        for I := 0 to P1.dep_005B415C - 1 do
          P54.dep_005B3994(F7C.dep_005B3408(P1.dep_005B415C));
        I2C := P1.dep_005B415C;
      end;
      V8(51);
      Exit;
    end;
    if P1.dep_005B3DE8 = 485 then
    begin
      FE0 := 485;
      Exit;
    end;
    if P1.dep_005B3DE8 = 486 then
    begin
      V8(52);
      Exit;
    end;

  except
  end;
end;
end.
