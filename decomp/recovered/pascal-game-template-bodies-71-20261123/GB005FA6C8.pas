unit GB005FA6C8;
interface
type
TB = class(TObject)
  Pad0: array[0..$43] of Byte;
  F48: Integer;
  Pad1: array[0..10] of Byte;
  F57: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual;
  procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual; procedure V16; virtual; procedure V17; virtual;
  procedure V18; virtual; procedure V19; virtual; procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25(B: Boolean); virtual; procedure V26; virtual; procedure V27; virtual; procedure V28; virtual; procedure V29; virtual;
  procedure V30; virtual; procedure V31; virtual; procedure V32; virtual; procedure V33; virtual; procedure V34; virtual; procedure V35; virtual;
  procedure V36; virtual; procedure V37; virtual; procedure V38; virtual; procedure V39; virtual; procedure V40; virtual; procedure V41; virtual;
  procedure V42; virtual; procedure V43; virtual; procedure V44; virtual; procedure V45; virtual; procedure V46; virtual; procedure V47; virtual;
  procedure V48; virtual; procedure V49; virtual; procedure V50; virtual; procedure V51; virtual; procedure V52; virtual; procedure V53; virtual;
  procedure V54; virtual; procedure V55; virtual; procedure V56; virtual; procedure V57; virtual; procedure V58; virtual; function V59: Integer; virtual;
  procedure dep_0048B27C(I: Integer);
  procedure dep_0048B2A0(I: Integer);
  function dep_0048B57C: Integer;
  function dep_0048B538: Integer;
  procedure dep_0048BB64(const S: AnsiString);
  procedure dep_0048BA54(B: Boolean);
end;
TV005FA6C8 = class(TB)
  Pad2: array[0..$2A3] of Byte;
  F2FC: TB;
  F300: TB;
  function sub_005FA6C8: Boolean;
end;
implementation
procedure TB.V0; begin end; procedure TB.V1; begin end; procedure TB.V2; begin end; procedure TB.V3; begin end; procedure TB.V4; begin end; procedure TB.V5; begin end;
procedure TB.V6; begin end; procedure TB.V7; begin end; procedure TB.V8; begin end; procedure TB.V9; begin end; procedure TB.V10; begin end; procedure TB.V11; begin end;
procedure TB.V12; begin end; procedure TB.V13; begin end; procedure TB.V14; begin end; procedure TB.V15; begin end; procedure TB.V16; begin end; procedure TB.V17; begin end;
procedure TB.V18; begin end; procedure TB.V19; begin end; procedure TB.V20; begin end; procedure TB.V21; begin end; procedure TB.V22; begin end; procedure TB.V23; begin end;
procedure TB.V24; begin end; procedure TB.V25(B: Boolean); begin end; procedure TB.V26; begin end; procedure TB.V27; begin end; procedure TB.V28; begin end; procedure TB.V29; begin end;
procedure TB.V30; begin end; procedure TB.V31; begin end; procedure TB.V32; begin end; procedure TB.V33; begin end; procedure TB.V34; begin end; procedure TB.V35; begin end;
procedure TB.V36; begin end; procedure TB.V37; begin end; procedure TB.V38; begin end; procedure TB.V39; begin end; procedure TB.V40; begin end; procedure TB.V41; begin end;
procedure TB.V42; begin end; procedure TB.V43; begin end; procedure TB.V44; begin end; procedure TB.V45; begin end; procedure TB.V46; begin end; procedure TB.V47; begin end;
procedure TB.V48; begin end; procedure TB.V49; begin end; procedure TB.V50; begin end; procedure TB.V51; begin end; procedure TB.V52; begin end; procedure TB.V53; begin end;
procedure TB.V54; begin end; procedure TB.V55; begin end; procedure TB.V56; begin end; procedure TB.V57; begin end; procedure TB.V58; begin end; function TB.V59: Integer; begin Result := 0; end;
procedure TB.dep_0048B27C(I: Integer); begin end;
procedure TB.dep_0048B2A0(I: Integer); begin end;
function TB.dep_0048B57C: Integer; begin Result := 0; end;
function TB.dep_0048B538: Integer; begin Result := 0; end;
procedure TB.dep_0048BB64(const S: AnsiString); begin end;
procedure TB.dep_0048BA54(B: Boolean); begin end;
function TV005FA6C8.sub_005FA6C8: Boolean;
begin
  if F2FC.F57 and F300.F57 then begin
    F2FC.dep_0048B27C($35);
    F2FC.dep_0048B2A0(dep_0048B57C - $21);
    F300.dep_0048B27C($BB);
    F300.dep_0048B2A0(dep_0048B57C - $21);
  end else if F2FC.F57 then begin
    F2FC.dep_0048B27C((dep_0048B538 - F2FC.F48) div 2);
    F2FC.dep_0048B2A0(dep_0048B57C - $21);
  end else begin
    if not F300.F57 then F300.dep_0048BB64('Close');
    F300.dep_0048BA54(True);
    F300.dep_0048B27C((dep_0048B538 - F300.F48) div 2);
    F300.dep_0048B2A0(dep_0048B57C - $21);
  end;
  F300.V25(True);
  F2FC.V25(True);
  Result := V59 = 1;
  F300.V25(False);
  F2FC.V25(False);
end;
end.
