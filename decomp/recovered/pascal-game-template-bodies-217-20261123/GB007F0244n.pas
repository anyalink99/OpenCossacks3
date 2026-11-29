unit GB007F0244n;
interface
uses Classes;
type
TVec4 = record X, Y, Z, W: Single; end;
TS8 = set of 0..7;
TG = record
  Pad0: array[0..$107] of Byte;
  F108: TS8;
end;
PG = ^TG;
TR0 = record
  Pad0: array[0..$4F] of Byte;
  F50: Pointer;
end;
PR0 = ^TR0;
TPR = record
  F0: PR0;
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
  F68: TVec4;
  Pad1: array[0..$102-$78-1] of Byte;
  F102: Boolean;
end;
PPR = ^TPR;
TE = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  Pad1: array[0..$81-$31-1] of Byte;
  F81: Byte;
  Pad2: array[0..1] of Byte;
  F84: Integer;
  function dep_0085AAE4: Boolean;
  function dep_0085AF74(I: Integer): TE;
  function dep_0085ABF8: Pointer;
  procedure dep_0085B184(I: Integer);
  procedure dep_0085AB7C(B: Byte);
end;
T38 = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TE;
end;
TU5 = class(TObject)
  function dep_004CA428: TVec4;
end;
TU14 = class(TObject)
  function dep_007EE008: Boolean;
  function dep_007EF9A4: Integer;
end;
TCollItem = class(TPersistent)
private
  FCollection: TObject;
  FID: Integer;
public
  procedure AbstractSlot8; virtual; abstract;
  constructor dep_004C4304(ACollection: TObject); virtual;
  procedure Assign(Source: TPersistent); override;
  procedure dep_004C4414(const Value: AnsiString); virtual;
  procedure dep_004C4474; virtual;
  procedure dep_004C4490; virtual;
  procedure dep_004C44E8; virtual;
  procedure dep_004C4600; virtual;
  procedure dep_004C4610; virtual;
  procedure dep_004C461C; virtual;
  procedure dep_004C4620; virtual;
end;
TBehaviour = class(TCollItem)
public
  constructor dep_004C4304(ACollection: TObject); override;
  destructor Destroy; override;
  procedure dep_004C4414(const Value: AnsiString); override;
  procedure dep_004C4474; override;
  procedure dep_004C4490; override;
  function dep_004CC5C8: TU5;
  function dep_004CC5D8: Boolean;
  procedure dep_004CC5F8; virtual;
  procedure dep_004CC5FC; virtual;
  procedure dep_004CC670; virtual;
  procedure dep_004CC720; virtual;
  procedure dep_004CC724; virtual;
  procedure dep_004CC728; virtual;
  procedure dep_004CC72C; virtual;
  procedure dep_004CC738; virtual;
  procedure dep_004CC73C; virtual;
  procedure dep_004CC748; virtual;
  procedure dep_004CC768; virtual;
  procedure dep_004CC784; virtual;
  procedure dep_004CC788; virtual;
  procedure dep_004CC790; virtual;
  procedure dep_004CC794; virtual;
  procedure dep_004CC7BC; virtual;
  procedure dep_004CC7C4; virtual;
end;
TEffect = class(TBehaviour)
private
  FC: Integer;
public
  procedure dep_004C4474; override;
  procedure dep_004C4490; override;
  constructor dep_004C4304(ACollection: TObject); override;
  procedure Assign(Source: TPersistent); override;
  procedure dep_004CC784; override;
  procedure dep_004CC728; override;
  procedure dep_004CC5FC; override;
  procedure dep_004CC670; override;
  procedure dep_004CCB3C; virtual;
  procedure dep_004CCB40; virtual;
  procedure dep_004CCB44; virtual;
  procedure dep_004CCB48; virtual;
  procedure dep_004CCB4C(X: Pointer; const R: TPR); virtual;
  procedure dep_004CCB50; virtual;
  procedure dep_004CCB54; virtual;
  procedure dep_004CCB58; virtual;
  procedure dep_004CCB5C; virtual;
  procedure dep_004CCB60; virtual;
  procedure dep_004CCB64; virtual;
end;
TPostEffect = class(TEffect)
public
  procedure dep_004CCB40; override;
end;
TU = class(TPostEffect)
private
  F10: TObject;
  F14: TU14;
  F18: Boolean;
  F19: Boolean;
  F1A: Byte;
  F1B: Byte;
  F1C: Byte;
  F1D: Byte;
  F1E: Byte;
  F1F: Byte;
  F20: TVec4;
  F30: Byte;
  F31: Byte;
  F32: Byte;
  F33: Byte;
  F34: Byte;
  F35: Byte;
  F36: Word;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
public
  procedure dep_004C4474; override;
  procedure dep_004C4490; override;
  procedure dep_007F19D0;
  constructor dep_004C4304(ACollection: TObject); override;
  destructor Destroy; override;
  procedure dep_007F1B20;
  procedure Assign(Source: TPersistent); override;
  procedure dep_007F1C28;
  procedure dep_004CC5F8; override;
  procedure AbstractSlot8; override;
  procedure dep_004C4600; override;
  procedure dep_004C461C; override;
  procedure dep_004CC784; override;
  procedure dep_004CC790; override;
  procedure dep_004CC788; override;
  procedure dep_004CC794; override;
  procedure dep_004CC7BC; override;
  procedure dep_004CC7C4; override;
  procedure dep_004CC728; override;
  procedure dep_004CC738; override;
  procedure dep_004CC72C; override;
  procedure dep_004CC73C; override;
  procedure dep_004CC748; override;
  procedure dep_004CC768; override;
  procedure dep_004CC5FC; override;
  procedure dep_004CC670; override;
  procedure dep_004CCB4C(X: Pointer; const R: TPR); override;
  procedure dep_004CCB54; override;
  procedure dep_007F8170(const R: TPR);
  procedure dep_007F825C;
  procedure dep_007F8300;
  procedure dep_007F83B8;
  procedure dep_007F83C8;
  procedure dep_007F8470(const R: TPR; E: TE);
  procedure dep_007F852C;
  procedure dep_007F8554;
  procedure dep_007F8560;
end;
TPA = array[0..0] of Pointer;
TD0089DD0C = class(TObject)
  F4: Integer;
  F8: ^TPA;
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
  procedure V19; virtual;
  constructor dep_0089DD0C;
  procedure dep_0089E0F0(N: Integer);
  procedure dep_0089E030(I: Integer; O: TObject);
  function dep_0089DF30(I: Integer): TU;
  procedure dep_0089DD90(O: TObject);
end;
TD0089DD0CC = class of TD0089DD0C;
T18 = class(TObject)
  procedure dep_004EF810(const R: TPR);
  procedure dep_004EFAFC(const R: TPR);
end;
T80 = class(TObject)
  procedure dep_004EEC6C(const R: TPR);
  procedure dep_004EECC8(const R: TPR);
end;
TR34 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: T18;
  Pad1: array[0..$80-$1C-1] of Byte;
  F80: T80;
end;
T34 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(I: Integer): TR34;
end;
T40 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
end;
TS = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TD0089DD0C;
  Pad1: array[0..3] of Byte;
  F38: T38;
  Pad2: array[0..3] of Byte;
  F40: T40;
  F44: TD0089DD0C;
  Pad3: array[0..$68-$48-1] of Byte;
  F68: Byte;
  Pad4: array[0..2] of Byte;
  F6C: Integer;
  F70: Boolean;
  procedure sub_007F0244(P: PPR);
end;
function dep_004A7E28(const A, B: TVec4; S: Single): Boolean;
procedure dep_0088F088(var G: TG; A: Byte);
procedure dep_0088FB78(var G: TG; A, B: Byte);
procedure dep_0088F244(var G: TG; E: TE; const R: TPR);
procedure dep_0088F1B8(var G: TG; E: TE; const R: TPR; O: TObject);
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TCollItem.dep_004C4304(ACollection: TObject); begin end;
procedure TCollItem.Assign(Source: TPersistent); begin end;
procedure TCollItem.dep_004C4414(const Value: AnsiString); begin end;
procedure TCollItem.dep_004C4474; begin end;
procedure TCollItem.dep_004C4490; begin end;
procedure TCollItem.dep_004C44E8; begin end;
procedure TCollItem.dep_004C4600; begin end;
procedure TCollItem.dep_004C4610; begin end;
procedure TCollItem.dep_004C461C; begin end;
procedure TCollItem.dep_004C4620; begin end;
constructor TBehaviour.dep_004C4304(ACollection: TObject); begin end;
destructor TBehaviour.Destroy; begin end;
procedure TBehaviour.dep_004C4414(const Value: AnsiString); begin end;
procedure TBehaviour.dep_004C4474; begin end;
procedure TBehaviour.dep_004C4490; begin end;
function TBehaviour.dep_004CC5C8: TU5; begin Result := nil; end;
function TBehaviour.dep_004CC5D8: Boolean; begin Result := False; end;
procedure TBehaviour.dep_004CC5F8; begin end;
procedure TBehaviour.dep_004CC5FC; begin end;
procedure TBehaviour.dep_004CC670; begin end;
procedure TBehaviour.dep_004CC720; begin end;
procedure TBehaviour.dep_004CC724; begin end;
procedure TBehaviour.dep_004CC728; begin end;
procedure TBehaviour.dep_004CC72C; begin end;
procedure TBehaviour.dep_004CC738; begin end;
procedure TBehaviour.dep_004CC73C; begin end;
procedure TBehaviour.dep_004CC748; begin end;
procedure TBehaviour.dep_004CC768; begin end;
procedure TBehaviour.dep_004CC784; begin end;
procedure TBehaviour.dep_004CC788; begin end;
procedure TBehaviour.dep_004CC790; begin end;
procedure TBehaviour.dep_004CC794; begin end;
procedure TBehaviour.dep_004CC7BC; begin end;
procedure TBehaviour.dep_004CC7C4; begin end;
procedure TEffect.dep_004C4474; begin end;
procedure TEffect.dep_004C4490; begin end;
constructor TEffect.dep_004C4304(ACollection: TObject); begin end;
procedure TEffect.Assign(Source: TPersistent); begin end;
procedure TEffect.dep_004CC784; begin end;
procedure TEffect.dep_004CC728; begin end;
procedure TEffect.dep_004CC5FC; begin end;
procedure TEffect.dep_004CC670; begin end;
procedure TEffect.dep_004CCB3C; begin end;
procedure TEffect.dep_004CCB40; begin end;
procedure TEffect.dep_004CCB44; begin end;
procedure TEffect.dep_004CCB48; begin end;
procedure TEffect.dep_004CCB4C(X: Pointer; const R: TPR); begin end;
procedure TEffect.dep_004CCB50; begin end;
procedure TEffect.dep_004CCB54; begin end;
procedure TEffect.dep_004CCB58; begin end;
procedure TEffect.dep_004CCB5C; begin end;
procedure TEffect.dep_004CCB60; begin end;
procedure TEffect.dep_004CCB64; begin end;
procedure TPostEffect.dep_004CCB40; begin end;
procedure TU.dep_004C4474; begin end;
procedure TU.dep_004C4490; begin end;
procedure TU.dep_007F19D0; begin end;
constructor TU.dep_004C4304(ACollection: TObject); begin end;
destructor TU.Destroy; begin end;
procedure TU.dep_007F1B20; begin end;
procedure TU.Assign(Source: TPersistent); begin end;
procedure TU.dep_007F1C28; begin end;
procedure TU.dep_004CC5F8; begin end;
procedure TU.AbstractSlot8; begin end;
procedure TU.dep_004C4600; begin end;
procedure TU.dep_004C461C; begin end;
procedure TU.dep_004CC784; begin end;
procedure TU.dep_004CC790; begin end;
procedure TU.dep_004CC788; begin end;
procedure TU.dep_004CC794; begin end;
procedure TU.dep_004CC7BC; begin end;
procedure TU.dep_004CC7C4; begin end;
procedure TU.dep_004CC728; begin end;
procedure TU.dep_004CC738; begin end;
procedure TU.dep_004CC72C; begin end;
procedure TU.dep_004CC73C; begin end;
procedure TU.dep_004CC748; begin end;
procedure TU.dep_004CC768; begin end;
procedure TU.dep_004CC5FC; begin end;
procedure TU.dep_004CC670; begin end;
procedure TU.dep_004CCB4C(X: Pointer; const R: TPR); begin end;
procedure TU.dep_004CCB54; begin end;
procedure TU.dep_007F8170(const R: TPR); begin end;
procedure TU.dep_007F825C; begin end;
procedure TU.dep_007F8300; begin end;
procedure TU.dep_007F83B8; begin end;
procedure TU.dep_007F83C8; begin end;
procedure TU.dep_007F8470(const R: TPR; E: TE); begin end;
procedure TU.dep_007F852C; begin end;
procedure TU.dep_007F8554; begin end;
procedure TU.dep_007F8560; begin end;
function TE.dep_0085AAE4: Boolean; begin Result := False; end;
function TE.dep_0085AF74(I: Integer): TE; begin Result := nil; end;
function TE.dep_0085ABF8: Pointer; begin Result := nil; end;
procedure TE.dep_0085B184(I: Integer); begin end;
procedure TE.dep_0085AB7C(B: Byte); begin end;
function TU5.dep_004CA428: TVec4; begin end;
function TU14.dep_007EE008: Boolean; begin Result := False; end;
function TU14.dep_007EF9A4: Integer; begin Result := 0; end;
procedure TD0089DD0C.V0; begin end; procedure TD0089DD0C.V1; begin end; procedure TD0089DD0C.V2; begin end;
procedure TD0089DD0C.V3; begin end; procedure TD0089DD0C.V4; begin end; procedure TD0089DD0C.V5; begin end;
procedure TD0089DD0C.V6; begin end; procedure TD0089DD0C.V7; begin end; procedure TD0089DD0C.V8; begin end;
procedure TD0089DD0C.V9; begin end; procedure TD0089DD0C.V10; begin end; procedure TD0089DD0C.V11; begin end;
procedure TD0089DD0C.V12; begin end; procedure TD0089DD0C.V13; begin end; procedure TD0089DD0C.V14; begin end;
procedure TD0089DD0C.V15; begin end; procedure TD0089DD0C.V16; begin end; procedure TD0089DD0C.V17; begin end;
procedure TD0089DD0C.V18; begin end; procedure TD0089DD0C.V19; begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TD0089DD0C.dep_0089E0F0(N: Integer); begin end;
procedure TD0089DD0C.dep_0089E030(I: Integer; O: TObject); begin end;
function TD0089DD0C.dep_0089DF30(I: Integer): TU; begin Result := nil; end;
procedure TD0089DD0C.dep_0089DD90(O: TObject); begin end;
procedure T18.dep_004EF810(const R: TPR); begin end;
procedure T18.dep_004EFAFC(const R: TPR); begin end;
procedure T80.dep_004EEC6C(const R: TPR); begin end;
procedure T80.dep_004EECC8(const R: TPR); begin end;
function T34.dep_00425DDC: Integer; begin Result := 0; end;
function T34.dep_004F0BE4(I: Integer): TR34; begin Result := nil; end;
function dep_004A7E28(const A, B: TVec4; S: Single): Boolean; begin Result := False; end;
procedure dep_0088F088(var G: TG; A: Byte); begin end;
procedure dep_0088FB78(var G: TG; A, B: Byte); begin end;
procedure dep_0088F244(var G: TG; E: TE; const R: TPR); begin end;
procedure dep_0088F1B8(var G: TG; E: TE; const R: TPR; O: TObject); begin end;
procedure TS.sub_007F0244(P: PPR);
var I, J: Integer; Saved: Boolean; G: TD0089DD0C; S84: Integer; S81: Byte; A: Pointer; E: TE;
  B: Boolean; C: TU; K: Integer; X: T38;
begin
  if F30.FC = 0 then Exit;
  if (F68 = 2) and (F40 <> nil) and (F40.F34.dep_00425DDC <> F44.FC) then begin
    F44.V19;
    F44.dep_0089E0F0(F40.F34.dep_00425DDC);
    for I := 0 to F44.FC - 1 do begin
      F44.dep_0089E030(I, dep_0089D1DC.dep_0089DD0C);
      F44.dep_0089DF30(I).F18 := False;
    end;
  end;
  X := F38;
  B := (X <> nil) and (X.FA4 <> nil) and X.FA4.F30 and X.FA4.dep_0085AAE4;
  if B then begin
    E := F38.FA4.dep_0085AF74(F6C);
    if E <> nil then begin
      A := F38.FA4.dep_0085ABF8;
      S84 := F38.FA4.F84;
      S81 := F38.FA4.F81;
      if A <> nil then dep_0088F244(P.F64^, F38.FA4, P^);
      F38.FA4.dep_0085B184(F6C);
      dep_0088F1B8(P.F64^, F38.FA4, P^, Self);
    end;
  end else E := nil;
  case F68 of
    0:
      for I := F30.FC - 1 downto 0 do begin
        C := F30.dep_0089DF30(I);
        if not F70 or dep_004A7E28(C.dep_004CC5C8.dep_004CA428, P.F68, 0) then begin
          C.dep_007F8170(P^);
          C.dep_007F8470(P^, E);
          C.dep_004CCB4C(P.F0.F50, P^);
        end;
      end;
    1:
      for I := 0 to F30.FC - 1 do begin
        C := F30.dep_0089DF30(I);
        if not F70 or dep_004A7E28(C.dep_004CC5C8.dep_004CA428, P.F68, 0) then begin
          C.dep_007F8170(P^);
          C.dep_007F8470(P^, E);
          C.dep_004CCB4C(P.F0.F50, P^);
        end;
      end;
    2: begin
      Saved := P.F102;
      for I := 0 to F30.FC - 1 do begin
        C := F30.dep_0089DF30(I);
        if C.F14.dep_007EE008 and C.dep_004CC5D8 and
          (not F70 or dep_004A7E28(C.dep_004CC5C8.dep_004CA428, P.F68, 0)) then begin
          K := C.F14.dep_007EF9A4;
          if (K >= 0) and (K < F44.FC) then TD0089DD0C(F44.F8^[K]).dep_0089DD90(C);
        end;
      end;
      for I := 0 to F44.FC - 1 do begin
        G := TD0089DD0C(F44.F8^[I]);
        if G.FC > 0 then begin
          dep_0088F088(P.F64^, 2);
          dep_0088F088(P.F64^, 0);
          dep_0088FB78(P.F64^, 1, 0);
          F40.F34.dep_004F0BE4(I).F18.dep_004EF810(P^);
          if 2 in P.F64^.F108 then F40.F34.dep_004F0BE4(I).F80.dep_004EEC6C(P^);
          P.F102 := True;
          for J := 0 to G.FC - 1 do begin
            C := TU(G.F8^[J]);
            C.dep_007F8170(P^);
            C.dep_007F8470(P^, E);
            C.dep_004CCB4C(P.F0.F50, P^);
          end;
          P.F102 := Saved;
          if 2 in P.F64^.F108 then F40.F34.dep_004F0BE4(I).F80.dep_004EECC8(P^);
          F40.F34.dep_004F0BE4(I).F18.dep_004EFAFC(P^);
          TD0089DD0C(F44.F8^[I]).V18;
        end;
      end;
      P.F102 := Saved;
    end;
  end;
  if E <> nil then begin
    dep_0088F244(P.F64^, F38.FA4, P^);
    if A <> nil then begin
      F38.FA4.F84 := S84;
      F38.FA4.dep_0085AB7C(S81);
      dep_0088F1B8(P.F64^, F38.FA4, P^, Self);
    end;
  end;
end;
end.

