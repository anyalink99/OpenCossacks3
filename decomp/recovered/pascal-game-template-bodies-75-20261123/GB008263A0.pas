unit GB008263A0;
interface
type
TG = record
  Pad0: array[0..$10F] of Byte;
  F110: Integer;
end;
PG = ^TG;
TPR = record
  Pad0: array[0..$5F] of Byte;
  F60: Byte;
  F61: Byte;
  F62: Byte;
  Pad1: Byte;
  F64: PG;
  Pad2: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
PPR = ^TPR;
TE = class(TObject)
  Pad0: array[0..$81-5] of Byte;
  F81: Byte;
  Pad1: array[0..$84-$82-1] of Byte;
  F84: Integer;
  function dep_0085ABF8: Pointer;
  function dep_0085AF74(I: Integer): TE;
  procedure dep_0085B184(I: Integer);
  procedure dep_0085AB7C(B: Byte);
end;
TX58 = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TE;
end;
TZ = class;
TEv = procedure(const R: TPR; Z: TZ) of object;
TZA = array[0..0] of TZ;
TLZ = class(TObject)
  F4: Integer;
  F8: ^TZA;
  FC: Integer;
  Pad0: array[0..$14-$10-1] of Byte;
  F14: Integer;
  procedure dep_0089E0F0(I: Integer);
  procedure dep_0089DD90(O: TObject);
end;
TZ = class(TObject)
  F4: TLZ;
  Pad0: array[0..$28-8-1] of Byte;
  F28: TEv;
  F30: Integer;
end;
TY = class(TObject)
  F4: TLZ;
end;
TX = class(TObject)
  F4: TY;
  F8: Integer;
end;
TXA = array[0..0] of TX;
TLX = class(TObject)
  F4: Integer;
  F8: ^TXA;
  FC: Integer;
end;
TLL = class(TObject)
  F4: TLX;
end;
TQ = class(TObject)
  F4: TLL;
  F8: TLL;
end;
TM = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  procedure dep_004A95B4(I: Integer);
  procedure dep_004AA56C(I: Integer);
end;
TS = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TX58;
  Pad1: array[0..$1A8-$5C-1] of Byte;
  F1A8: TQ;
  Pad2: array[0..$1B4-$1AC-1] of Byte;
  F1B4: TLZ;
  F1B8: TM;
  Pad3: array[0..$1CC-$1BC-1] of Byte;
  F1CC: TZ;
  F1D0: TX;
  procedure sub_008263A0(var P: TPR; B: Boolean);
end;
procedure dep_0088F244(var G: TG; E: TE; const R: TPR);
procedure dep_0088F1B8(var G: TG; E: TE; const R: TPR; O: TObject);
procedure dep_004A9348(A, B: Integer; C: TM; D: TLZ);
var dep_008FA708: Integer;
var dep_008FA70C: Integer;
implementation
function TE.dep_0085ABF8: Pointer; begin Result := nil; end;
function TE.dep_0085AF74(I: Integer): TE; begin Result := nil; end;
procedure TE.dep_0085B184(I: Integer); begin end;
procedure TE.dep_0085AB7C(B: Byte); begin end;
procedure TLZ.dep_0089E0F0(I: Integer); begin end;
procedure TLZ.dep_0089DD90(O: TObject); begin end;
procedure TM.dep_004A95B4(I: Integer); begin end;
procedure TM.dep_004AA56C(I: Integer); begin end;
procedure dep_0088F244(var G: TG; E: TE; const R: TPR); begin end;
procedure dep_0088F1B8(var G: TG; E: TE; const R: TPR; O: TObject); begin end;
procedure dep_004A9348(A, B: Integer; C: TM; D: TLZ); begin end;
procedure TS.sub_008263A0(var P: TPR; B: Boolean);
var I: Integer; L: TLL; X: TX; Y: TY; Flag: Boolean; E2: TE; S61: Byte; A: Pointer; E: TE;
  S84: Integer; S81: Byte; J, N: Integer; Z: TZ;
begin
  S61 := P.F61;
  P.F61 := 1;
  if P.F102 then L := F1A8.F8 else L := F1A8.F4;
  if B then begin
    A := F58.F190.dep_0085ABF8;
    S84 := F58.F190.F84;
    S81 := F58.F190.F81;
    if A <> nil then dep_0088F244(P.F64^, F58.F190, P);
    if P.F102 then E := F58.F190.dep_0085AF74(-7) else E := nil;
    if E <> nil then begin
      F58.F190.dep_0085B184(-7);
      dep_0088F1B8(P.F64^, F58.F190, P, Self);
    end;
  end else begin
    A := nil;
    E := nil;
  end;
  for I := 0 to L.F4.FC - 1 do begin
    X := L.F4.F8^[I];
    Flag := False;
    E2 := nil;
    Y := X.F4;
    F1B8.dep_004A95B4(0);
    F1B4.dep_0089E0F0(0);
    if Y.F4.FC > F1B8.F10 then begin
      F1B8.F10 := Y.F4.FC;
      F1B4.F14 := F1B8.F10;
    end;
    Inc(dep_008FA70C, Y.F4.FC);
    for J := Y.F4.FC - 1 downto 0 do begin
      if Y.F4.F8^[J].F4.FC > 0 then begin
        if not Flag then begin
          E2 := nil;
          Flag := True;
          if B = True then begin
            E2 := F58.F190.dep_0085AF74(X.F8);
            if E2 <> nil then begin
              F58.F190.dep_0085B184(X.F8);
              dep_0088F1B8(P.F64^, F58.F190, P, Self);
            end;
          end;
        end;
        Inc(dep_008FA708);
        Z := Y.F4.F8^[J];
        if Z.F30 = 0 then begin
          Z.F28(P, Z);
          Z.F4.dep_0089E0F0(0);
        end else begin
          F1B4.dep_0089DD90(Z);
          F1B8.dep_004AA56C(Z.F30);
        end;
      end;
    end;
    if F1B8.F8 > 0 then begin
      if F1B8.F8 > 1 then dep_004A9348(0, F1B8.F8 - 1, F1B8, F1B4);
      for J := F1B4.FC - 1 downto 0 do begin
        Z := F1B4.F8^[J];
        if Z.F30 < 100 then begin
          Z.F28(P, Z);
          Z.F4.dep_0089E0F0(0);
        end else if Z.F30 = 300 then begin
          F1CC := Z;
          F1D0 := X;
        end;
      end;
    end;
    if E2 <> nil then dep_0088F244(P.F64^, F58.F190, P);
  end;
  if E <> nil then dep_0088F244(P.F64^, F58.F190, P);
  if A <> nil then begin
    F58.F190.F84 := S84;
    F58.F190.dep_0085AB7C(S81);
    dep_0088F1B8(P.F64^, F58.F190, P, Self);
  end;
  P.F61 := S61;
end;
end.
