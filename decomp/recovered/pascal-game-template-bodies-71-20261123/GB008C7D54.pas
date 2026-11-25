unit GB008C7D54;
interface
type
TS = set of 0..7;
TW4 = class(TObject)
  Pad0: array[0..$D] of Byte;
  F12: TS;
end;
TWI = class(TObject)
  F4: TW4;
end;
TW218 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual;
  function V6(I: Integer): TWI; virtual;
end;
TWL = class(TObject)
  Pad0: array[0..$213] of Byte;
  F218: TW218;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual; procedure V27; virtual;
  procedure V28; virtual; procedure V29; virtual; procedure V30; virtual; procedure V31; virtual;
  procedure V32; virtual; procedure V33; virtual; procedure V34; virtual; procedure V35; virtual;
  procedure V36; virtual; procedure V37; virtual; procedure V38; virtual; procedure V39; virtual;
  procedure V40; virtual; procedure V41; virtual; procedure V42; virtual; procedure V43; virtual;
  procedure V44; virtual; procedure V45; virtual; procedure V46; virtual; procedure V47; virtual;
  procedure V48; virtual; procedure V49; virtual;
  function V50: Integer; virtual;
  procedure V51; virtual; procedure V52; virtual; procedure V53; virtual; procedure V54; virtual;
  procedure V55; virtual; procedure V56; virtual; procedure V57; virtual; procedure V58; virtual;
  procedure V59; virtual;
  function V60: Integer; virtual;
  function dep_0046CD80(I: Integer): Boolean;
end;
TWC = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual; procedure V27; virtual;
  procedure V28; virtual; procedure V29; virtual; procedure V30; virtual; procedure V31; virtual;
  procedure V32; virtual; procedure V33; virtual; procedure V34; virtual; procedure V35; virtual;
  procedure V36; virtual; procedure V37; virtual; procedure V38; virtual; procedure V39; virtual;
  procedure V40; virtual; procedure V41; virtual; procedure V42; virtual; procedure V43; virtual;
  procedure V44; virtual; procedure V45; virtual; procedure V46; virtual; procedure V47; virtual;
  procedure V48; virtual; procedure V49; virtual;
  function V50: Boolean; virtual;
end;
TWP = class(TObject)
  F4: TW4;
end;
TV008C7D54 = class(TObject)
  Pad0: array[0..$3C7] of Byte;
  F3CC: TWL;
  Pad1: array[0..$57] of Byte;
  F428: TWC;
  Pad2: array[0..$D3] of Byte;
  F500: Boolean;
  Pad3: array[0..2] of Byte;
  F504: TObject;
  function dep_008C70D8: TWP;
  procedure dep_008C3EF0;
  procedure sub_008C7D54(Sender: TObject);
end;
implementation
procedure TW218.V0; begin end; procedure TW218.V1; begin end; procedure TW218.V2; begin end;
procedure TW218.V3; begin end; procedure TW218.V4; begin end; procedure TW218.V5; begin end;
function TW218.V6(I: Integer): TWI; begin Result := nil; end;
procedure TWL.V0; begin end;
procedure TWL.V1; begin end;
procedure TWL.V2; begin end;
procedure TWL.V3; begin end;
procedure TWL.V4; begin end;
procedure TWL.V5; begin end;
procedure TWL.V6; begin end;
procedure TWL.V7; begin end;
procedure TWL.V8; begin end;
procedure TWL.V9; begin end;
procedure TWL.V10; begin end;
procedure TWL.V11; begin end;
procedure TWL.V12; begin end;
procedure TWL.V13; begin end;
procedure TWL.V14; begin end;
procedure TWL.V15; begin end;
procedure TWL.V16; begin end;
procedure TWL.V17; begin end;
procedure TWL.V18; begin end;
procedure TWL.V19; begin end;
procedure TWL.V20; begin end;
procedure TWL.V21; begin end;
procedure TWL.V22; begin end;
procedure TWL.V23; begin end;
procedure TWL.V24; begin end;
procedure TWL.V25; begin end;
procedure TWL.V26; begin end;
procedure TWL.V27; begin end;
procedure TWL.V28; begin end;
procedure TWL.V29; begin end;
procedure TWL.V30; begin end;
procedure TWL.V31; begin end;
procedure TWL.V32; begin end;
procedure TWL.V33; begin end;
procedure TWL.V34; begin end;
procedure TWL.V35; begin end;
procedure TWL.V36; begin end;
procedure TWL.V37; begin end;
procedure TWL.V38; begin end;
procedure TWL.V39; begin end;
procedure TWL.V40; begin end;
procedure TWL.V41; begin end;
procedure TWL.V42; begin end;
procedure TWL.V43; begin end;
procedure TWL.V44; begin end;
procedure TWL.V45; begin end;
procedure TWL.V46; begin end;
procedure TWL.V47; begin end;
procedure TWL.V48; begin end;
procedure TWL.V49; begin end;
function TWL.V50: Integer; begin Result := 0; end;
procedure TWL.V51; begin end;
procedure TWL.V52; begin end;
procedure TWL.V53; begin end;
procedure TWL.V54; begin end;
procedure TWL.V55; begin end;
procedure TWL.V56; begin end;
procedure TWL.V57; begin end;
procedure TWL.V58; begin end;
procedure TWL.V59; begin end;
function TWL.V60: Integer; begin Result := 0; end;
procedure TWC.V0; begin end;
procedure TWC.V1; begin end;
procedure TWC.V2; begin end;
procedure TWC.V3; begin end;
procedure TWC.V4; begin end;
procedure TWC.V5; begin end;
procedure TWC.V6; begin end;
procedure TWC.V7; begin end;
procedure TWC.V8; begin end;
procedure TWC.V9; begin end;
procedure TWC.V10; begin end;
procedure TWC.V11; begin end;
procedure TWC.V12; begin end;
procedure TWC.V13; begin end;
procedure TWC.V14; begin end;
procedure TWC.V15; begin end;
procedure TWC.V16; begin end;
procedure TWC.V17; begin end;
procedure TWC.V18; begin end;
procedure TWC.V19; begin end;
procedure TWC.V20; begin end;
procedure TWC.V21; begin end;
procedure TWC.V22; begin end;
procedure TWC.V23; begin end;
procedure TWC.V24; begin end;
procedure TWC.V25; begin end;
procedure TWC.V26; begin end;
procedure TWC.V27; begin end;
procedure TWC.V28; begin end;
procedure TWC.V29; begin end;
procedure TWC.V30; begin end;
procedure TWC.V31; begin end;
procedure TWC.V32; begin end;
procedure TWC.V33; begin end;
procedure TWC.V34; begin end;
procedure TWC.V35; begin end;
procedure TWC.V36; begin end;
procedure TWC.V37; begin end;
procedure TWC.V38; begin end;
procedure TWC.V39; begin end;
procedure TWC.V40; begin end;
procedure TWC.V41; begin end;
procedure TWC.V42; begin end;
procedure TWC.V43; begin end;
procedure TWC.V44; begin end;
procedure TWC.V45; begin end;
procedure TWC.V46; begin end;
procedure TWC.V47; begin end;
procedure TWC.V48; begin end;
procedure TWC.V49; begin end;
function TWC.V50: Boolean; begin Result := False; end;
function TWL.dep_0046CD80(I: Integer): Boolean; begin Result := False; end;
function TV008C7D54.dep_008C70D8: TWP; begin Result := nil; end;
procedure TV008C7D54.dep_008C3EF0; begin end;
procedure TV008C7D54.sub_008C7D54(Sender: TObject);
var I: Integer;
begin
  if F504 <> nil then
    if F3CC.V60 = 0 then begin
      if F428.V50 then
        dep_008C70D8.F4.F12 := dep_008C70D8.F4.F12 + [3]
      else
        dep_008C70D8.F4.F12 := dep_008C70D8.F4.F12 - [3];
      F500 := True;
      dep_008C3EF0;
    end else
      for I := 0 to F3CC.V50 - 1 do
        if F3CC.dep_0046CD80(I) then begin
          if F428.V50 then
            F3CC.F218.V6(I).F4.F12 := F3CC.F218.V6(I).F4.F12 + [3]
          else
            F3CC.F218.V6(I).F4.F12 := F3CC.F218.V6(I).F4.F12 - [3];
          F500 := True;
          dep_008C3EF0;
        end;
end;
end.
