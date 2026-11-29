unit GB007352B0;
interface
{$G+}
uses GC007352B0;
type
TVec3 = record X, Y, Z: Single; end;
TR3C = record A, B, C: Single; end;
T18 = class(TObject) procedure dep_00865418(W: Integer; S: AnsiString); end;
TE = class(TObject) Pad0: array[0..$18-4-1] of Byte; F18: T18;
  procedure dep_00864350(W: Integer; V: Integer);
  procedure dep_0086429C(W: Integer; S: Single); end;
T38 = class(TObject) procedure dep_00890D00(const R: TR3C); end;
T10 = class(TObject) Pad0: array[0..$18-4-1] of Byte; F18: TE; Pad1: array[0..$38-$1C-1] of Byte; F38: T38;
  procedure dep_007B1F54(O: TObject);
  procedure dep_007BFD1C(S: Single);
  procedure dep_007B2004(W: Integer); end;
T1C = class(TObject) Pad0: array[0..$24-4-1] of Byte; F24: TE; Pad1: array[0..$4C-$28-1] of Byte; F4C: Integer;
  procedure dep_0078F670(W: Integer); end;
TC = class(TObject) Pad0: array[0..$44-4-1] of Byte; F44: Integer;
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
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure VA4(X: Integer); virtual;
  function dep_007C32EC: TE;
  procedure dep_007CFD1C(const V: TVec3);
  procedure dep_007CA4F8(W: Integer); end;
T710 = class(TObject) Pad0: array[0..$2C0-4-1] of Byte; F2C0: TE;
  procedure dep_0076C98C(W: Integer); end;
T70 = class(TObject) procedure dep_007175F0(X, Z: Single; var Y: Single);
  function dep_00710248: T710; end;
TR = class(TObject) function dep_005B3E84(var K: Byte; N: Integer): Boolean;
  function dep_005B4170: Integer;
  function dep_005B4134(A, B: Single): TR3C;
  function dep_005B4110(A, B: Single): Single;
 function dep_005B412C: TR3C;
  function dep_005B4148: Single;
  function dep_005B41A4: Integer;
  function dep_005B4180: SmallInt;
  function dep_005B415C: Integer;
  function dep_005B419C: AnsiString;
  function dep_005B40BC: Byte;
  function dep_005B4194: AnsiString; end;
TP = class(TObject) Pad0: array[0..$70-4-1] of Byte; F70: T70; Pad1: array[0..$13C-$74-1] of Byte; F13C: Integer; F140: Single; F144: Single;
 procedure dep_00734250(R: TR; var A: T10; var B: T1C);
  procedure dep_007341E4(R: TR; var C: TC);
  procedure dep_00734220(R: TR; var B: T1C);
  function sub_007352B0(R: TR): Boolean; end;
procedure dep_008CE250(A: Integer; const S: AnsiString);
implementation
procedure dep_008CE250(A: Integer; const S: AnsiString); begin end;
procedure T18.dep_00865418(W: Integer; S: AnsiString); begin end;
procedure TE.dep_00864350(W: Integer; V: Integer); begin end;
procedure TE.dep_0086429C(W: Integer; S: Single); begin end;
procedure T38.dep_00890D00(const R: TR3C); begin end;
procedure T10.dep_007B1F54(O: TObject); begin end;
procedure T10.dep_007BFD1C(S: Single); begin end;
procedure T10.dep_007B2004(W: Integer); begin end;
procedure T1C.dep_0078F670(W: Integer); begin end;
procedure TC.V0; begin end;
procedure TC.V1; begin end;
procedure TC.V2; begin end;
procedure TC.V3; begin end;
procedure TC.V4; begin end;
procedure TC.V5; begin end;
procedure TC.V6; begin end;
procedure TC.V7; begin end;
procedure TC.V8; begin end;
procedure TC.V9; begin end;
procedure TC.V10; begin end;
procedure TC.V11; begin end;
procedure TC.V12; begin end;
procedure TC.V13; begin end;
procedure TC.V14; begin end;
procedure TC.V15; begin end;
procedure TC.V16; begin end;
procedure TC.V17; begin end;
procedure TC.V18; begin end;
procedure TC.V19; begin end;
procedure TC.V20; begin end;
procedure TC.V21; begin end;
procedure TC.V22; begin end;
procedure TC.V23; begin end;
procedure TC.V24; begin end;
procedure TC.V25; begin end;
procedure TC.V26; begin end;
procedure TC.V27; begin end;
procedure TC.V28; begin end;
procedure TC.V29; begin end;
procedure TC.V30; begin end;
procedure TC.V31; begin end;
procedure TC.V32; begin end;
procedure TC.V33; begin end;
procedure TC.V34; begin end;
procedure TC.V35; begin end;
procedure TC.V36; begin end;
procedure TC.V37; begin end;
procedure TC.V38; begin end;
procedure TC.V39; begin end;
procedure TC.V40; begin end;
procedure TC.VA4(X: Integer); begin end;
function TC.dep_007C32EC: TE; begin Result := nil; end;
procedure TC.dep_007CFD1C(const V: TVec3); begin end;
procedure TC.dep_007CA4F8(W: Integer); begin end;
procedure T710.dep_0076C98C(W: Integer); begin end;
procedure T70.dep_007175F0(X, Z: Single; var Y: Single); begin end;
function T70.dep_00710248: T710; begin Result := nil; end;
function TR.dep_005B3E84(var K: Byte; N: Integer): Boolean; begin Result := False; end;
function TR.dep_005B4170: Integer; begin Result := 0; end;
function TR.dep_005B4134(A, B: Single): TR3C; begin end;
function TR.dep_005B4110(A, B: Single): Single; begin Result := 0; end;
function TR.dep_005B412C: TR3C; begin end;
function TR.dep_005B4148: Single; begin Result := 0; end;
function TR.dep_005B41A4: Integer; begin Result := 0; end;
function TR.dep_005B4180: SmallInt; begin Result := 0; end;
function TR.dep_005B415C: Integer; begin Result := 0; end;
function TR.dep_005B419C: AnsiString; begin end;
function TR.dep_005B40BC: Byte; begin Result := 0; end;
function TR.dep_005B4194: AnsiString; begin end;
procedure TP.dep_00734250(R: TR; var A: T10; var B: T1C); begin end;
procedure TP.dep_007341E4(R: TR; var C: TC); begin end;
procedure TP.dep_00734220(R: TR; var B: T1C); begin end;
function TP.sub_007352B0(R: TR): Boolean;
var
  LC: TC;
  L10, L14: T10;
  K15: Byte;
  L1C, L20: T1C;
  K21, K22: Byte;
  V: TVec3;
  R3C: TR3C;
  E: TE;
  W: Integer;
begin
  Result := False;
  E := nil;
  R.dep_005B3E84(K15, 1);
  if K15 = 1 then
  begin
    dep_00734250(R, L10, L1C);
    if L10 <> nil then E := L10.F18;
    L1C.F4C := R.dep_005B4170;
    R.dep_005B3E84(K21, 1);
    if K21 = 1 then
    begin
      dep_00734250(R, L14, L20);
      L10.dep_007B1F54(L14);
    end
    else if K21 = 2 then
    begin
      dep_007341E4(R, LC);
      L10.dep_007B1F54(LC);
    end
    else
      L10.dep_007B1F54(nil);
    if F13C > 0 then
    begin
      R3C := R.dep_005B4134(F140, F144);
      L10.F38.dep_00890D00(R3C);
      L10.dep_007BFD1C(R.dep_005B4110(F140, F144));
    end
    else
    begin
      R3C := R.dep_005B412C;
      L10.F38.dep_00890D00(R3C);
      L10.dep_007BFD1C(R.dep_005B4148);
    end;
  end
  else if K15 = 2 then
  begin
    dep_007341E4(R, LC);
    if LC <> nil then
    begin
      E := LC.dep_007C32EC;
      V.X := R.dep_005B4110(F140, F144);
      V.Z := R.dep_005B4110(F140, F144);
      F70.dep_007175F0(V.X, V.Z, V.Y);
      V.Y := V.Y + 3.25;
      LC.dep_007CFD1C(V);
      LC.VA4(LC.F44);
    end
    else
    begin
      R.dep_005B41A4;
      R.dep_005B41A4;
    end;
  end
  else if K15 = 3 then
  begin
    dep_00734220(R, L1C);
    if L1C <> nil then E := L1C.F24;
  end
  else if K15 = 4 then
    E := F70.dep_00710248.F2C0;
  if E = nil then Exit;
  if not R.dep_005B3E84(K22, 1) then Exit;
  while K22 <> 0 do
  begin
    if K22 = 2 then
    begin
      W := R.dep_005B4180;
      E.dep_00864350(W, R.dep_005B415C);
    end
    else if K22 = 3 then
    begin
      W := R.dep_005B4180;
      E.dep_0086429C(W, R.dep_005B4148);
    end
    else if K22 = 4 then
    begin
      W := R.dep_005B4180;
      E.F18.dep_00865418(W, R.dep_005B419C);
    end
    else if K22 = 1 then
    begin
      if F13C > 0 then
      begin
        W := R.dep_005B40BC;
        if W = 255 then W := -1;
      end
      else
        W := R.dep_005B4180;
      case K15 of
        1: L10.dep_007B2004(W);
        3: L1C.dep_0078F670(W);
        2: LC.dep_007CA4F8(W);
        4: F70.dep_00710248.dep_0076C98C(W);
      end;
    end
    else if K22 = 5 then
    begin
      W := R.dep_005B40BC;
      case W of
      0: dep_00904464 := R.dep_005B415C;
      1: dep_00904468 := R.dep_005B415C;
      2: dep_0090446C := R.dep_005B415C;
      3: dep_00904470 := R.dep_005B415C;
      4: dep_00904474 := R.dep_005B415C;
      5: dep_00904478 := R.dep_005B415C;
      6: dep_0090447C := R.dep_005B415C;
      7: dep_00904480 := R.dep_005B415C;
      else
        begin dep_008CE250(0, 'Invalid synch action'); Exit; end;
      end;
    end
    else if K22 = 6 then
    begin
      W := R.dep_005B40BC;
      case W of
      0: dep_0090448C := R.dep_005B4148;
      1: dep_00904490 := R.dep_005B4148;
      2: dep_00904494 := R.dep_005B4148;
      3: dep_00904498 := R.dep_005B4148;
      4: dep_0090449C := R.dep_005B4148;
      5: dep_009044A0 := R.dep_005B4148;
      6: dep_009044A4 := R.dep_005B4148;
      7: dep_009044A8 := R.dep_005B4148;
      else
        begin dep_008CE250(0, 'Invalid synch action'); Exit; end;
      end;
    end
    else if K22 = 7 then
    begin
      W := R.dep_005B40BC;
      case W of
      0: dep_009044AC := R.dep_005B4194;
      1: dep_009044B0 := R.dep_005B4194;
      2: dep_009044B4 := R.dep_005B4194;
      3: dep_009044B8 := R.dep_005B4194;
      4: dep_009044BC := R.dep_005B4194;
      5: dep_009044C0 := R.dep_005B4194;
      6: dep_009044C4 := R.dep_005B4194;
      7: dep_009044C8 := R.dep_005B4194;
      else
        begin dep_008CE250(0, 'Invalid synch action'); Exit; end;
      end;
    end
    else
    begin
      dep_008CE250(0, 'Invalid synch action');
      Exit;
    end;
    if not R.dep_005B3E84(K22, 1) then Exit;
  end;
  Result := True;
end;

end.