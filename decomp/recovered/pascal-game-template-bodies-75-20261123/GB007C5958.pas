unit GB007C5958;
interface
{$G+}
uses GC007C5958;
type
TS8 = set of 0..7;
TSL = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TL = class;
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Pointer;
  F10: Integer;
  F14: AnsiString;
  F18: Boolean;
  Pad1: array[0..2] of Byte;
  F1C: TSL;
  F20: AnsiString;
  F24: Boolean;
  Pad2: array[0..2] of Byte;
  F28: TSL;
  F2C: Byte;
  Pad3: array[0..2] of Byte;
  F30: AnsiString;
  function dep_00844258(P: Pointer): TL;
end;
TL = class(TObject)
  function dep_00843E5C: Integer;
  function dep_00843E04(I: Integer): TI;
end;
TDD24 = class(TObject)
  function dep_0083F088: Integer;
end;
TDD = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Pointer;
  F24: TDD24;
end;
TD = class(TObject)
  function dep_00573A00: Pointer;
  function dep_00573AD8: TDD;
end;
TGC = class(TObject)
  function dep_00572B04(P: Pointer): TD;
end;
TGB = class(TObject)
  function dep_00572DF0(I: Integer): TGC;
end;
TGA = class(TObject)
  function dep_00710068: TGB;
end;
TT = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TX2 = class(TObject)
  function dep_00565904(const S: AnsiString): TT;
end;
TG2 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  Pad1: array[0..2] of Byte;
  F14: AnsiString;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3(P: Pointer); virtual;
end;
TRE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Boolean;
end;
TR = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3(P: TDD24); virtual;
  function dep_0083F060(I: Integer): TRE;
end;
TX = class(TObject)
  procedure dep_007C76B8(P: Pointer);
  procedure dep_007C7300(P: Pointer);
  function dep_007C76A8: TX2;
  procedure dep_007C6E28(A: TDD; const V: TVec3; G: TG2; R: TR; Z1, Z2, Z3, Z4, Z5: Integer);
  procedure dep_007CA310(const S: AnsiString);
end;
TC8 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Pointer;
  function dep_00846754(P: Pointer): Boolean;
end;
TS = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TS8;
  Pad1: array[0..$A8-$55-1] of Byte;
  FA8: Pointer;
  Pad2: array[0..$C8-$AC-1] of Byte;
  FC8: TC8;
  Pad3: array[0..$1A8-$CC-1] of Byte;
  F1A8: Byte;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual;
  function V27(C: TClass): TX; virtual;
  function dep_007C749C: Pointer;
  procedure dep_007C39A0;
  procedure sub_007C5958(P: TI);
end;
TC007C3160 = class(TObject)
end;
var dep_009051E8: TG2;
var dep_009051EC: TR;
implementation
function TSL.V3(I: Integer): AnsiString; begin end;
procedure TSL.V0; begin end; procedure TSL.V1; begin end; procedure TSL.V2; begin end; procedure TSL.V4; begin end;
function TSL.V5: Integer; begin Result := 0; end;
function TI.dep_00844258(P: Pointer): TL; begin Result := nil; end;
function TL.dep_00843E5C: Integer; begin Result := 0; end;
function TL.dep_00843E04(I: Integer): TI; begin Result := nil; end;
function TDD24.dep_0083F088: Integer; begin Result := 0; end;
function TD.dep_00573A00: Pointer; begin Result := nil; end;
function TD.dep_00573AD8: TDD; begin Result := nil; end;
function TGC.dep_00572B04(P: Pointer): TD; begin Result := nil; end;
function TGB.dep_00572DF0(I: Integer): TGC; begin Result := nil; end;
function TGA.dep_00710068: TGB; begin Result := nil; end;
function TX2.dep_00565904(const S: AnsiString): TT; begin Result := nil; end;
procedure TG2.V0; begin end; procedure TG2.V1; begin end; procedure TG2.V2; begin end;
procedure TG2.V3(P: Pointer); begin end;
procedure TR.V0; begin end; procedure TR.V1; begin end; procedure TR.V2; begin end;
procedure TR.V3(P: TDD24); begin end;
function TR.dep_0083F060(I: Integer): TRE; begin Result := nil; end;
procedure TX.dep_007C76B8(P: Pointer); begin end;
procedure TX.dep_007C7300(P: Pointer); begin end;
function TX.dep_007C76A8: TX2; begin Result := nil; end;
procedure TX.dep_007C6E28(A: TDD; const V: TVec3; G: TG2; R: TR; Z1, Z2, Z3, Z4, Z5: Integer); begin end;
procedure TX.dep_007CA310(const S: AnsiString); begin end;
function TC8.dep_00846754(P: Pointer): Boolean; begin Result := False; end;
procedure TS.V0; begin end; procedure TS.V1; begin end; procedure TS.V2; begin end; procedure TS.V3; begin end;
procedure TS.V4; begin end; procedure TS.V5; begin end; procedure TS.V6; begin end; procedure TS.V7; begin end;
procedure TS.V8; begin end; procedure TS.V9; begin end; procedure TS.V10; begin end; procedure TS.V11; begin end;
procedure TS.V12; begin end; procedure TS.V13; begin end; procedure TS.V14; begin end; procedure TS.V15; begin end;
procedure TS.V16; begin end; procedure TS.V17; begin end; procedure TS.V18; begin end; procedure TS.V19; begin end;
procedure TS.V20; begin end; procedure TS.V21; begin end; procedure TS.V22; begin end; procedure TS.V23; begin end;
procedure TS.V24; begin end; procedure TS.V25; begin end; procedure TS.V26; begin end;
function TS.V27(C: TClass): TX; begin Result := nil; end;
function TS.dep_007C749C: Pointer; begin Result := nil; end;
procedure TS.dep_007C39A0; begin end;
procedure TS.sub_007C5958(P: TI);
var I: Integer; Saved: TS8; X: TX; D: TD; S1, S2: AnsiString; R: TR; T: TT; L: TL; Y: TGC;
begin
  L := nil;
  if (P <> nil) and FC8.dep_00846754(FC8.F50) then begin
    L := P.dep_00844258(dep_007C749C);
    F1A8 := P.F10;
  end;
  if (L <> nil) and (L.dep_00843E5C > 0) then begin
    dep_007C39A0;
    for I := 0 to L.dep_00843E5C - 1 do begin
      P := L.dep_00843E04(I);
      if (P <> nil) and ((P.F2C = 0) or (Random(2) = 1)) and (P.F2C <> 2) then begin
        Y := TGA(dep_008FA508).dep_00710068.dep_00572DF0(P.F10);
        if Y <> nil then begin
          D := Y.dep_00572B04(P.FC);
          if D <> nil then begin
            Saved := F54;
            F54 := F54 + [0];
            X := V27(TC007C3160);
            F54 := Saved;
            X.dep_007C76B8(D.dep_00573A00);
            X.dep_007C7300(FA8);
            if P.F18 and (P.F1C.V5 > 0) then S1 := P.F1C.V3(Random(P.F1C.V5))
            else S1 := P.F14;
            dep_009051E8.V3(D.dep_00573AD8.F20);
            dep_009051E8.F10 := False;
            dep_009051E8.F14 := S1;
            R := nil;
            if (Length(P.F20) > 0) or (P.F24 and (P.F28.V5 > 0)) then begin
              T := X.dep_007C76A8.dep_00565904(S1);
              if T <> nil then begin
                if P.F24 and (P.F28.V5 > 0) then S2 := P.F28.V3(Random(P.F28.V5))
                else S2 := P.F20;
                if (T.F10 >= 0) and (T.F10 < D.dep_00573AD8.F24.dep_0083F088) then begin
                  R := dep_009051EC;
                  R.V3(D.dep_00573AD8.F24);
                  R.dep_0083F060(T.F10).F10 := False;
                  R.dep_0083F060(T.F10).FC := S2;
                end;
              end;
            end;
            X.dep_007C6E28(D.dep_00573AD8, dep_008F4A98, dep_009051E8, R, 0, 0, 0, 0, 0);
            if Length(P.F30) > 0 then X.dep_007CA310(P.F30);
          end;
        end;
      end;
    end;
  end;
end;
end.
