unit GB00826770;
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
TV = class(TObject)
  function dep_0085600C: Boolean;
  function dep_00855FE0: Boolean;
end;
TW = class(TObject)
  F4: Byte;
  Pad0: array[0..$10-5-1] of Byte;
  F10: TV;
end;
TZ = class(TObject)
  Pad0: array[0..$E0-5] of Byte;
  FE0: TW;
end;
TY = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: TZ;
end;
TE = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  function dep_0085AAE4: Boolean;
  function dep_0085AF74(I: Integer): TE;
  procedure dep_0085B184(I: Integer);
end;
TX58 = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TY;
  Pad1: array[0..$190-$5C-1] of Byte;
  F190: TE;
  procedure dep_0081EAA8(const R: TPR; var A, B: Byte; var C: Integer; var D, E: Byte);
  procedure dep_0081EBA4(const R: TPR; A, B: Byte; C: Integer; D, E: Byte);
end;
TQ = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$34-$10-1] of Byte;
  F34: Integer;
  procedure dep_00821410(const R: TPR);
end;
TQA = array[0..0] of TQ;
TLst = class(TObject)
  F4: Integer;
  F8: ^TQA;
  FC: Integer;
end;
TH = class(TObject)
  procedure dep_00545D08;
end;
TK4 = class(TObject)
  procedure dep_0089E0F0(I: Integer);
end;
TK = class(TObject)
  F4: TK4;
end;
TS = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TX58;
  Pad1: array[0..$150-$5C-1] of Byte;
  F150: Integer;
  Pad2: array[0..$1A0-$154-1] of Byte;
  F1A0: TH;
  Pad3: array[0..$1AC-$1A4-1] of Byte;
  F1AC: TH;
  Pad4: array[0..$1C0-$1B0-1] of Byte;
  F1C0: TLst;
  Pad5: array[0..$1C8-$1C4-1] of Byte;
  F1C8: TK;
  F1CC: TK;
  procedure dep_008263A0(const R: TPR; B: Boolean);
  procedure dep_00826FA0(const R: TPR);
  procedure dep_008272E0(const R: TPR; B: Boolean);
  procedure dep_00825FE0(const R: TPR);
  procedure dep_00827814(const R: TPR; B: Boolean);
  procedure sub_00826770(P: PPR);
end;
TL = packed record
  S61, S62, A, B: Byte;
  C: Integer;
  D, E: Byte;
end;
procedure dep_0088F244(var G: TG; E: TE; const R: TPR);
procedure dep_0088F1B8(var G: TG; E: TE; const R: TPR; O: TObject);
implementation
function TV.dep_0085600C: Boolean; begin Result := False; end;
function TV.dep_00855FE0: Boolean; begin Result := False; end;
function TE.dep_0085AAE4: Boolean; begin Result := False; end;
function TE.dep_0085AF74(I: Integer): TE; begin Result := nil; end;
procedure TE.dep_0085B184(I: Integer); begin end;
procedure TX58.dep_0081EAA8(const R: TPR; var A, B: Byte; var C: Integer; var D, E: Byte); begin end;
procedure TX58.dep_0081EBA4(const R: TPR; A, B: Byte; C: Integer; D, E: Byte); begin end;
procedure TQ.dep_00821410(const R: TPR); begin end;
procedure TH.dep_00545D08; begin end;
procedure TK4.dep_0089E0F0(I: Integer); begin end;
procedure TS.dep_008263A0(const R: TPR; B: Boolean); begin end;
procedure TS.dep_00826FA0(const R: TPR); begin end;
procedure TS.dep_008272E0(const R: TPR; B: Boolean); begin end;
procedure TS.dep_00825FE0(const R: TPR); begin end;
procedure TS.dep_00827814(const R: TPR; B: Boolean); begin end;
procedure dep_0088F244(var G: TG; E: TE; const R: TPR); begin end;
procedure dep_0088F1B8(var G: TG; E: TE; const R: TPR; O: TObject); begin end;
procedure TS.sub_00826770(P: PPR);
var L: TL; W: TW; I: Integer; Q: TQ; E: TE;
begin
  W := F58.F58.FB4.FE0;
  if (P.F64^.F110 = 1) and not P.F102 and (W <> nil) and (W.F4 >= 2) and (P.F60 <> 2)
    and W.F10.dep_0085600C and W.F10.dep_00855FE0 then begin
    L.S62 := P.F62;
    P.F62 := 2;
    L.S61 := P.F61;
    P.F61 := 1;
    Inc(F150);
    for I := F1C0.FC - 1 downto 0 do begin
      Q := F1C0.F8^[I];
      if (Q.FC > 1) and (Q.F34 <> F150) then begin
        Q.F34 := F150;
        Q.dep_00821410(P^);
      end;
    end;
    E := F58.F190;
    if E.F30 and E.dep_0085AAE4 then E := F58.F190.dep_0085AF74(-7) else E := nil;
    F58.dep_0081EAA8(P^, L.A, L.B, L.C, L.D, L.E);
    if W.F4 = 3 then begin
      if E <> nil then begin
        F58.F190.dep_0085B184(-7);
        dep_0088F1B8(P.F64^, F58.F190, P^, Self);
      end;
      dep_008263A0(P^, F58.F190.F30 and F58.F190.dep_0085AAE4);
      if E <> nil then dep_0088F244(P.F64^, F58.F190, P^);
      dep_00826FA0(P^);
      if E <> nil then begin
        F58.F190.dep_0085B184(-7);
        dep_0088F1B8(P.F64^, F58.F190, P^, Self);
      end;
      dep_008272E0(P^, F58.F190.F30 and F58.F190.dep_0085AAE4);
      if E <> nil then dep_0088F244(P.F64^, F58.F190, P^);
      F1AC.dep_00545D08;
      dep_00825FE0(P^);
    end else begin
      if E <> nil then begin
        F58.F190.dep_0085B184(-7);
        dep_0088F1B8(P.F64^, F58.F190, P^, Self);
      end;
      dep_008263A0(P^, F58.F190.F30 and F58.F190.dep_0085AAE4);
      F1A0.dep_00545D08;
      dep_008272E0(P^, F58.F190.F30 and F58.F190.dep_0085AAE4);
      if E <> nil then dep_0088F244(P.F64^, F58.F190, P^);
      F1AC.dep_00545D08;
      dep_00825FE0(P^);
    end;
    if F1CC <> nil then F1CC.F4.dep_0089E0F0(0);
    if F1C8 <> nil then F1C8.F4.dep_0089E0F0(0);
    F58.dep_0081EBA4(P^, L.A, L.B, L.C, L.D, L.E);
    dep_00827814(P^, F58.F190.F30 and F58.F190.dep_0085AAE4);
    P.F61 := L.S61;
    P.F62 := L.S62;
  end;
end;
end.
