unit GB0087F47C;
{$G+}
interface
uses GC0087F47C;
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TV3O = class
  function dep_00890C98: TVec3;
  procedure dep_00890C7C(const V: TVec3);
end;
TV4O = class
  Pad: array[0..$18-5] of Byte;
  F18: TVec4;
end;
TObj = class
  function dep_007CCD38(const S: AnsiString; B: Boolean): TObj;
end;
TC007C3160 = class(TObj)
  Pad: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad2: array[0..$174-$A1-1] of Byte;
  F174: Integer;
  function dep_007C7D48: AnsiString;
  function dep_007C7E58: AnsiString;
end;
TK = class function dep_00828528(N: Integer): TObj; end;
TH = class function dep_0078F998(const A, B: AnsiString): TObj; end;
TG = class
  Pad: array[0..$60-5] of Byte; F60: TH;
  function dep_00710238: TK;
end;
TR = class
  function dep_00896BAC(const N, Def: AnsiString): AnsiString;
  function dep_00896B1C(const N: AnsiString; Def: Single): Single;
  function dep_008967B4(const N: AnsiString; Def: Boolean): Boolean;
  function dep_00896A8C(const N: AnsiString; Def: Integer): Integer;
  function dep_008974F4(const N: AnsiString; const Def: TVec3; Cnt: Integer): TVec3;
  function dep_00896CD4(const N: AnsiString; const Def: TVec4; Cnt: Integer): TVec4;
end;
TB = class
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure V3(const S: AnsiString); virtual; abstract;
end;
TX0087F47C = class(TB)
  Pad4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: TObject;
  F14: TV3O;
  F18: TObj;
  F1C: TV3O;
  F20, F24, F28, F2C: Single;
  F30, F34, F38: TV4O;
  F3C, F3D, F3E, F3F: Boolean;
  Pad40: array[0..7] of Byte;
  F48, F49: Byte;
  Pad4A: Word;
  F4C: AnsiString;
  function dep_004CC5C8: TObj;
  procedure dep_0088047C(P: TObject);
  function sub_0087F47C(P1: TR): Boolean;
end;
var dep_008FC414: ^TG;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Byte;
implementation
function TV3O.dep_00890C98: TVec3; begin end;
procedure TV3O.dep_00890C7C(const V: TVec3); begin end;
function TObj.dep_007CCD38(const S: AnsiString; B: Boolean): TObj; begin Result := nil; end;
function TC007C3160.dep_007C7D48: AnsiString; begin end;
function TC007C3160.dep_007C7E58: AnsiString; begin end;
function TK.dep_00828528(N: Integer): TObj; begin Result := nil; end;
function TH.dep_0078F998(const A, B: AnsiString): TObj; begin Result := nil; end;
function TG.dep_00710238: TK; begin Result := nil; end;
function TR.dep_00896BAC(const N, Def: AnsiString): AnsiString; begin end;
function TR.dep_00896B1C(const N: AnsiString; Def: Single): Single; begin Result := 0; end;
function TR.dep_008967B4(const N: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TR.dep_00896A8C(const N: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TR.dep_008974F4(const N: AnsiString; const Def: TVec3; Cnt: Integer): TVec3; begin end;
function TR.dep_00896CD4(const N: AnsiString; const Def: TVec4; Cnt: Integer): TVec4; begin end;
function TX0087F47C.dep_004CC5C8: TObj; begin Result := nil; end;
procedure TX0087F47C.dep_0088047C(P: TObject); begin end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Byte; begin Result := 0; end;

function TX0087F47C.sub_0087F47C(P1: TR): Boolean;
var S: AnsiString; B: Boolean; S1, S2: AnsiString; X: TX; N: Integer;
begin
  if P1 <> nil then begin
    V3(P1.dep_00896BAC('LibSourceName', F8));
    S := P1.dep_00896BAC('LibManagerName', '');
    if (S <> '') and (dep_004CC5C8 <> nil) and (dep_008F4D4C <> nil) then begin
      X := dep_008F4D4C.dep_0076046C(S);
      if (X <> nil) and (X.F10 <> nil) and (X.F10 <> F10) and (X.dep_0075F3C0 = 4) then
        dep_0088047C(X.F10);
    end;
    if (F18 <> nil) and (F18 is TC007C3160) then begin
      B := P1.dep_008967B4('TargetObjChild', not TC007C3160(F18).FA0);
      N := P1.dep_00896A8C('TargetObjUID', TC007C3160(F18).F174);
      S1 := P1.dep_00896BAC('TargetObjCustom', TC007C3160(F18).dep_007C7D48);
      S2 := P1.dep_00896BAC('TargetObjPlayer', TC007C3160(F18).dep_007C7E58);
    end else begin
      B := P1.dep_008967B4('TargetObjChild', False);
      N := P1.dep_00896A8C('TargetObjUID', 0);
      S1 := P1.dep_00896BAC('TargetObjCustom', '');
      S2 := P1.dep_00896BAC('TargetObjPlayer', '');
    end;
    if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then begin
      if (S1 <> '') and (B <> False) then F18 := dep_004CC5C8.dep_007CCD38(S1, True)
      else if N > 0 then F18 := dep_008FC414^.dep_00710238.dep_00828528(N)
      else if S1 <> '' then F18 := dep_008FC414^.F60.dep_0078F998(S2, S1)
      else F18 := nil;
    end else
      F18 := nil;
    F14.dep_00890C7C(P1.dep_008974F4('Target', F14.dep_00890C98, 3));
    F1C.dep_00890C7C(P1.dep_008974F4('Offset', F1C.dep_00890C98, 3));
    F20 := P1.dep_00896B1C('GlowSize', F20);
    F24 := P1.dep_00896B1C('CoreSize', F24);
    F28 := P1.dep_00896B1C('Vibrate', F28);
    F2C := P1.dep_00896B1C('Wildness', F2C);
    F30.F18 := P1.dep_00896CD4('InnerColor', F30.F18, 4);
    F34.F18 := P1.dep_00896CD4('OuterColor', F34.F18, 4);
    F38.F18 := P1.dep_00896CD4('CoreColor', F38.F18, 4);
    F3C := P1.dep_008967B4('Core', F3C);
    F3D := P1.dep_008967B4('Glow', F3D);
    F3E := P1.dep_008967B4('ZWrite', F3E);
    F3F := P1.dep_008967B4('ZTest', F3F);
    F4C := P1.dep_00896BAC('OnCalcPointState', F4C);
    F48 := dep_00895358(dep_008F5A78, P1.dep_00896BAC('CoreBlendingMode', ''), F48);
    F49 := dep_00895358(dep_008F5A78, P1.dep_00896BAC('GlowBlendingMode', ''), F49);
    Result := True;
  end else
    Result := False;
end;
end.
