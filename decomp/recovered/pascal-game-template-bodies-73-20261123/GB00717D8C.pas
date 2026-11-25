unit GB00717D8C;
interface
type
TC = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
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
  procedure V14(B: Boolean); virtual;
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
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46; virtual;
  procedure V47; virtual;
  procedure V48; virtual;
  procedure V49; virtual;
  procedure V50; virtual;
  procedure V51; virtual;
  procedure V52; virtual;
  procedure V53; virtual;
  procedure V54; virtual;
  procedure V55; virtual;
  procedure V56; virtual;
  procedure V57; virtual;
  procedure V58; virtual;
  procedure V59; virtual;
  procedure V60; virtual;
  procedure V61; virtual;
  procedure V62; virtual;
  procedure V63; virtual;
  procedure V64; virtual;
  procedure V65; virtual;
  procedure V66; virtual;
  procedure V67; virtual;
  procedure V68; virtual;
  procedure V69; virtual;
  procedure V70; virtual;
  procedure V71; virtual;
  procedure V72; virtual;
  procedure V73; virtual;
  procedure V74; virtual;
  procedure V75; virtual;
  procedure V76; virtual;
  procedure V77; virtual;
  procedure V78(X: Integer); virtual;
end;
TP = class(TObject)
  Pad0: array[0..$124-5] of Byte;
  F124, F128, F12C, F130, F134: TC;
  procedure dep_005DC5A4;
end;
TA = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TP;
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005A4860(I: Integer): TE;
end;
TB = class(TObject)
  Pad0: array[0..$F8-5] of Byte;
  FF8: TL;
end;
TD = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Boolean;
end;
TV = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TB;
  Pad1: array[0..$58-$54-1] of Byte;
  F58: TA;
  Pad2: array[0..$6C-$5C-1] of Byte;
  F6C: TD;
  procedure sub_00717D8C(A, B, C, D, E: Boolean);
end;
implementation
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
procedure TC.V14(B: Boolean); begin end;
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
procedure TC.V41; begin end;
procedure TC.V42; begin end;
procedure TC.V43; begin end;
procedure TC.V44; begin end;
procedure TC.V45; begin end;
procedure TC.V46; begin end;
procedure TC.V47; begin end;
procedure TC.V48; begin end;
procedure TC.V49; begin end;
procedure TC.V50; begin end;
procedure TC.V51; begin end;
procedure TC.V52; begin end;
procedure TC.V53; begin end;
procedure TC.V54; begin end;
procedure TC.V55; begin end;
procedure TC.V56; begin end;
procedure TC.V57; begin end;
procedure TC.V58; begin end;
procedure TC.V59; begin end;
procedure TC.V60; begin end;
procedure TC.V61; begin end;
procedure TC.V62; begin end;
procedure TC.V63; begin end;
procedure TC.V64; begin end;
procedure TC.V65; begin end;
procedure TC.V66; begin end;
procedure TC.V67; begin end;
procedure TC.V68; begin end;
procedure TC.V69; begin end;
procedure TC.V70; begin end;
procedure TC.V71; begin end;
procedure TC.V72; begin end;
procedure TC.V73; begin end;
procedure TC.V74; begin end;
procedure TC.V75; begin end;
procedure TC.V76; begin end;
procedure TC.V77; begin end;
procedure TC.V78(X: Integer); begin end;
procedure TP.dep_005DC5A4; begin end;
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_005A4860(I: Integer): TE; begin Result := nil; end;
procedure TV.sub_00717D8C(A, B, C, D, E: Boolean);
var P: TP;
begin
  if (F58 <> nil) and (F58.F34 <> nil) then begin
    P := F58.F34;
    if A <> P.F124.F64 then begin
      if A and (F50.FF8.dep_00425DDC > 0) then P.F124.V78(F50.FF8.dep_005A4860(0).FC);
      P.F124.V14(A);
    end;
    if B <> P.F128.F64 then begin
      if B and (F50.FF8.dep_00425DDC > 0) then P.F128.V78(F50.FF8.dep_005A4860(0).FC);
      P.F128.V14(B);
    end;
    if C <> P.F12C.F64 then begin
      if C and (F50.FF8.dep_00425DDC > 0) then P.F12C.V78(F50.FF8.dep_005A4860(0).FC);
      P.F12C.V14(C);
    end;
{$B+}
    if D or E then
{$B-}
      if F6C.F1C then P.dep_005DC5A4;
{$B-}
    if P.F130 <> nil then begin
      if D and (F50.FF8.dep_00425DDC > 0) then P.F130.V78(F50.FF8.dep_005A4860(0).FC);
      P.F130.V14(D and F6C.F1C);
    end;
    if P.F134 <> nil then begin
      if E and (F50.FF8.dep_00425DDC > 0) then P.F134.V78(F50.FF8.dep_005A4860(0).FC);
      P.F134.V14(E and F6C.F1C);
    end;
  end;
end;

end.
