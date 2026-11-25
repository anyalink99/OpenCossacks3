unit GB007075F4;
interface
type
TPoint = record X, Y: Integer; end;
TS8 = set of (e0, e1, e2, e3, e4, e5, e6, e7);
TX = class;
TN = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TDoc = class(TObject)
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TXc = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: Integer; virtual;
end;
TComp = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TXc;
end;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
  function dep_0089DF38(O: TObject): Integer;
end;
TS32 = set of (s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21, s22, s23, s24, s25, s26, s27, s28, s29, s30, s31);
TV = class(TObject)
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
  function V11(const Name: AnsiString; Cls: TS32; X: TXc; N: Integer; const P: TPoint): TComp; virtual;
  procedure V12(C: TComp); virtual;
  function V13(const S: AnsiString): TObject; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  function V16(const S: AnsiString; K: Byte; A, B: Integer): TX; virtual;
  procedure V17; virtual;
  function V18(const S: AnsiString; X: TXc; P: Pointer): TComp; virtual;
end;
TX = class(TV)
  Pad0: array[0..11] of Byte;
  F10: TS8;
  Pad1: array[0..114] of Byte;
  F84: TL;
  F88: TL;
  F8C: TL;
  procedure dep_00707FD4;
  function dep_0051FC74(const S: AnsiString): TObject;
  function dep_0051FCB0(const S: AnsiString): TX;
  function dep_0051FCC8(const S: AnsiString): TComp;
  procedure dep_0051A538(const S: AnsiString; E: TObject);
  function dep_00707220(const S: AnsiString; O: TX): TXc;
  procedure sub_007075F4(R: TDoc; B: Boolean; A1, A2, A3, A4: Boolean);
end;
function dep_008CECB0(const S: AnsiString): AnsiString;
function dep_00407E5C(X, Y: Integer): TPoint;
procedure dep_00412B18(var Obj);
implementation
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TDoc.dep_0089909C: Integer; begin Result := 0; end;
function TDoc.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TXc.V0; begin end;
procedure TXc.V1; begin end;
function TXc.V2: Integer; begin Result := 0; end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TL.dep_0089DF38(O: TObject): Integer; begin Result := 0; end;
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V17; begin end;
function TV.V11(const Name: AnsiString; Cls: TS32; X: TXc; N: Integer; const P: TPoint): TComp; begin Result := nil; end;
procedure TV.V12(C: TComp); begin end;
function TV.V13(const S: AnsiString): TObject; begin Result := nil; end;
function TV.V16(const S: AnsiString; K: Byte; A, B: Integer): TX; begin Result := nil; end;
function TV.V18(const S: AnsiString; X: TXc; P: Pointer): TComp; begin Result := nil; end;
procedure TX.dep_00707FD4; begin end;
function TX.dep_0051FC74(const S: AnsiString): TObject; begin Result := nil; end;
function TX.dep_0051FCB0(const S: AnsiString): TX; begin Result := nil; end;
function TX.dep_0051FCC8(const S: AnsiString): TComp; begin Result := nil; end;
procedure TX.dep_0051A538(const S: AnsiString; E: TObject); begin end;
function TX.dep_00707220(const S: AnsiString; O: TX): TXc; begin Result := nil; end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_00407E5C(X, Y: Integer): TPoint; begin Result.X := X; Result.Y := Y; end;
procedure dep_00412B18(var Obj); begin end;
procedure TX.sub_007075F4(R: TDoc; B: Boolean; A1, A2, A3, A4: Boolean);
var Comp: TComp; X: TXc; Owner: TX; I, J: Integer; P: Pointer; List, It: TN; E: TObject;
begin
  if (R <> nil) and (R.dep_0089909C > 0) then begin
    if B then dep_00707FD4;
    List := R.dep_008990A4(0);
    if A1 then
      for I := 0 to List.dep_008959B0 - 1 do begin
        It := List.dep_00895D5C(I);
        E := dep_0051FC74(It.F14);
        if E = nil then begin
          E := V13(It.F14 + '=' + It.F10);
          if E <> nil then F8C.dep_0089DD90(E)
          else dep_008CECB0('LoadGlobal() - failed to create constant: ' + It.F14 + '=' + It.F10);
        end else if not B then
          dep_0051A538(It.F14 + '=' + It.F10, E)
        else
          dep_008CECB0('LoadGlobal() - already existed constant: ' + It.F14 + '=' + It.F10);
      end;
    if A2 or A3 then
      if R.dep_0089909C > 1 then begin
        List := R.dep_008990A4(1);
        for I := 0 to List.dep_008959B0 - 1 do begin
          It := List.dep_00895D5C(I);
          if It.dep_008959B0 > 0 then begin
            if A2 then begin
              Owner := dep_0051FCB0(It.F14);
              if Owner = nil then Owner := V16(It.F14, 3, 0, 1);
              if Owner <> nil then begin
                for J := 0 to It.dep_008959B0 - 1 do begin
                  X := dep_00707220(It.dep_00895D5C(J).F10, Owner);
                  if X <> nil then begin
                    Comp := Owner.dep_0051FCC8(It.dep_00895D5C(J).F14);
                    if Comp = nil then begin
                      Comp := Owner.V11(It.dep_00895D5C(J).F14, [s7, s12], X, 0, dep_00407E5C(0, 0));
                      if Comp = nil then dep_008CECB0('LoadGlobal() - failed to create member of class: ' + It.F14 + '::' + It.dep_00895D5C(J).F14 + '=' + It.dep_00895D5C(J).F10);
                    end else if B then
                      dep_008CECB0('LoadGlobal() - already existed member of class: ' + It.F14 + '::' + It.dep_00895D5C(J).F14 + '=' + It.dep_00895D5C(J).F10)
                    else if (Comp.F18 <> X) and not (e2 in Owner.F10) then begin
                      dep_008CECB0('LoadGlobal() - recreate existed member of class: ' + It.F14 + '::' + It.dep_00895D5C(J).F14 + '=' + It.dep_00895D5C(J).F10);
                      Owner.V12(Comp);
                      dep_00412B18(Comp);
                      Comp := Owner.V11(It.dep_00895D5C(J).F14, [s7, s12], X, 0, dep_00407E5C(0, 0));
                      if Comp = nil then dep_008CECB0('LoadGlobal() - failed to create member of class: ' + It.F14 + '::' + It.dep_00895D5C(J).F14 + '=' + It.dep_00895D5C(J).F10);
                    end;
                  end else
                    dep_008CECB0('LoadGlobal() - failed to create member of class: ' + It.F14 + '::' + It.dep_00895D5C(J).F14 + '=' + It.dep_00895D5C(J).F10);
                end;
                if A4 then Owner.V8;
                if F88.dep_0089DF38(Owner) = -1 then F88.dep_0089DD90(Owner);
              end else
                dep_008CECB0('LoadGlobal() - failed to create class: ' + It.F14);
            end;
          end else if A3 then begin
            Comp := dep_0051FCC8(It.F14);
            if Comp <> nil then begin
              if B then dep_008CECB0('LoadGlobal() - already existed variable: ' + It.F14 + '=' + It.F10);
            end else begin
              X := dep_00707220(It.F10, nil);
              if X <> nil then begin
                GetMem(P, X.V2);
                FillChar(P^, X.V2, 0);
                Comp := V18(It.F14, X, P);
                if Comp = nil then begin
                  FreeMem(P);
                  dep_008CECB0('LoadGlobal() - failed to create variable: ' + It.F14 + '=' + It.F10);
                end else
                  F84.dep_0089DD90(Comp);
              end;
            end;
          end;
        end;
      end;
  end;
end;
end.
