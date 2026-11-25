unit GB00826FA0;
interface
type
TGL = class;
TA = record
  Pad0: array[0..$63] of Byte;
  F64: TGL;
end;
PA = ^TA;
TE = class;
TV = class;
TL = class;
TArrE = array[0..0] of TE;
PArrE = ^TArrE;
TL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PArrE;
  FC: Integer;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  procedure dep_0089E0F0(N: Integer);
  procedure dep_0089DD90(O: TObject);
end;
TEv = procedure(var A: TA; E: TE) of object;
TE = class(TObject)
  F4: TL;
  Pad0: array[0..$1F] of Byte;
  F28: TEv;
  F30: Integer;
end;
TK = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..3] of Byte;
  F10: Integer;
  procedure dep_004A95B4(N: Integer);
  procedure dep_004AA56C(N: Integer);
end;
TP = class(TObject)
  Pad0: array[0..$2B] of Byte;
  F30: Boolean;
  Pad1: array[0..$4F] of Byte;
  F81: Byte;
  Pad2: array[0..1] of Byte;
  F84: Integer;
  function dep_0085ABF8: TObject;
  function dep_0085AAE4: Boolean;
  function dep_0085AF74(N: Integer): TObject;
  procedure dep_0085B184(N: Integer);
  procedure dep_0085AB7C(B: Byte);
end;
TQ = class(TObject)
  Pad0: array[0..$18B] of Byte;
  F190: TP;
end;
TGL = class(TObject)
  procedure dep_0088F244(P: TP; var A: TA);
  procedure dep_0088F1B8(P: TP; var A: TA; S: TV);
end;

TH = class(TObject)
  F4: TL;
end;
TV = class(TObject)
  Pad0: array[0..$53] of Byte;
  F58: TQ;
  Pad1: array[0..$143] of Byte;
  F1A0: TH;
  Pad2: array[0..$F] of Byte;
  F1B4: TL;
  F1B8: TK;
  Pad3: array[0..7] of Byte;
  F1C4: TE;
  F1C8: TE;
  procedure sub_00826FA0(var A: TA);
end;
var dep_008FA6FC: Integer;
var dep_008FA700: Integer;
procedure dep_004A9348(L, R: Integer; K: TK; Items: TL);
implementation
procedure TL.dep_0089E0F0(N: Integer); begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
procedure TK.dep_004A95B4(N: Integer); begin end;
procedure TK.dep_004AA56C(N: Integer); begin end;
function TP.dep_0085ABF8: TObject; begin Result := nil; end;
function TP.dep_0085AAE4: Boolean; begin Result := False; end;
function TP.dep_0085AF74(N: Integer): TObject; begin Result := nil; end;
procedure TP.dep_0085B184(N: Integer); begin end;
procedure TP.dep_0085AB7C(B: Byte); begin end;
procedure TGL.dep_0088F244(P: TP; var A: TA); begin end;
procedure TGL.dep_0088F1B8(P: TP; var A: TA; S: TV); begin end;
procedure dep_004A9348(L, R: Integer; K: TK; Items: TL); begin end;
{$R-}
procedure TV.sub_00826FA0(var A: TA);
var P1, P2: TObject; B: Byte; Sv: Integer; I: Integer; E: TE;
begin
  P1 := F58.F190.dep_0085ABF8;
  Sv := F58.F190.F84;
  B := F58.F190.F81;
  if P1 <> nil then
    A.F64.dep_0088F244(F58.F190, A);
  if F58.F190.F30 and F58.F190.dep_0085AAE4 then
    P2 := F58.F190.dep_0085AF74(-7)
  else
    P2 := nil;
  if P2 <> nil then begin
    F58.F190.dep_0085B184(-7);
    A.F64.dep_0088F1B8(F58.F190, A, Self);
  end;
  F1B8.dep_004A95B4(0);
  F1B4.dep_0089E0F0(0);
  if F1A0.F4.FC > F1B8.F10 then begin
    F1B8.F10 := F1A0.F4.FC;
    F1B4.F14 := F1B8.F10;
  end;
  dep_008FA700 := F1A0.F4.FC;
  for I := F1A0.F4.FC - 1 downto 0 do
    if F1A0.F4.F8^[I].F4.FC > 0 then begin
      Inc(dep_008FA6FC);
      E := F1A0.F4.F8^[I];
      if E.F30 = 0 then begin
        E.F28(A, E);
        E.F4.dep_0089E0F0(0);
      end else begin
        F1B4.dep_0089DD90(E);
        F1B8.dep_004AA56C(E.F30);
      end;
    end;
  if F1B8.F8 > 0 then begin
    if F1B8.F8 > 1 then
      dep_004A9348(0, F1B8.F8 - 1, F1B8, F1B4);
    for I := F1B4.FC - 1 downto 0 do begin
      E := F1B4.F8^[I];
      if E.F30 < 100 then begin
        E.F28(A, E);
        E.F4.dep_0089E0F0(0);
      end else if E.F30 = 100 then
        F1C4 := E
      else if E.F30 = 200 then
        F1C8 := E;
    end;
  end;
  if P2 <> nil then
    A.F64.dep_0088F244(F58.F190, A);
  if P1 <> nil then begin
    F58.F190.F84 := Sv;
    F58.F190.dep_0085AB7C(B);
    A.F64.dep_0088F1B8(F58.F190, A, Self);
  end;
end;
end.
