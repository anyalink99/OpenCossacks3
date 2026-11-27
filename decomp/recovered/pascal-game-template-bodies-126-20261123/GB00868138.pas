unit GB00868138;
interface
type
TC008670D4 = class(TObject) end;
TB = class(TObject)
  function dep_004D1860: Integer;
  function dep_004D1868: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$50-$4-1] of Byte;
  F50: TB;
end;
TOb = class(TObject)
  Pad0: array[0..$F4-$4-1] of Byte;
  FF4: Single;
  FF8: Single;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V25; virtual; abstract;
  procedure V26; virtual; abstract;
  procedure V27; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V29; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V31; virtual; abstract;
  procedure V32; virtual; abstract;
  procedure V33; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V35; virtual; abstract;
  procedure V36; virtual; abstract;
  procedure V37; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V39; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V41; virtual; abstract;
  procedure V42; virtual; abstract;
  procedure V43; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V45; virtual; abstract;
  procedure V46; virtual; abstract;
  procedure V47; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V49; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure V51; virtual; abstract;
  procedure V52; virtual; abstract;
  procedure V53; virtual; abstract;
  procedure V54; virtual; abstract;
  function V55(K, C: Byte): Integer; virtual; abstract;
  function V56(K, C: Byte): Integer; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$58-$4-1] of Byte;
  F58: TOb;
  F5C: TA;
  Pad1: array[$60..$A7] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad2: array[$B0..$B3] of Byte;
  FB4: Byte;
  FB5: Byte;
  Pad3: array[$B6..$B7] of Byte;
  FB8: Integer;
  FBC: Integer;
  Pad4: array[$C0..$C4] of Byte;
  FC5: Byte;
  Pad5: array[$C6..$F3] of Byte;
  FF4: Single;
  FF8: Single;
  function sub_00868138: Integer;
end;
function dep_004A6A5C(V: Single): Integer;
implementation
function TB.dep_004D1860: Integer; begin end;
function TB.dep_004D1868: Integer; begin end;
function dep_004A6A5C(V: Single): Integer; begin end;
function TX.sub_00868138: Integer;
var K: Byte;
begin
  K := FB5;
  if (K > 3) and not (TObject(F58) is TC008670D4) then
    Dec(K, 3);
  case K of
    0: Result := FB8;
    2: Result := dep_004A6A5C((F5C.F50.dep_004D1860 div 2 + FB8) - (FA8 div 2) * FF4);
    1: Result := F5C.F50.dep_004D1860 + FB8;
    3: Result := dep_004A6A5C((F5C.F50.dep_004D1860 + FB8) - FA8 * FF4);
    4: Result := dep_004A6A5C(F58.V55(K, FC5) + FB8 * F58.FF4);
    6: Result := dep_004A6A5C(F58.V55(K, FC5) + FB8 * F58.FF4 - (FA8 div 2) * FF4);
    5: Result := dep_004A6A5C(F58.V55(K, FC5) + FB8 * F58.FF4);
    7: Result := dep_004A6A5C(F58.V55(K, FC5) + FB8 * F58.FF4 - FA8 * FF4);
  end;
end;
end.
