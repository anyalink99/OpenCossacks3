//sym TV008EE490.sub_008EE490
//keep ["TC004650D4"]
unit GB008EE490;
interface
type
TWC = class(TObject)
  procedure dep_0048BB64(const S: AnsiString);
end;
TC004650D4 = class(TWC)
  Pad0: array[0..527] of Byte;
  F214: Integer;
end;
TWD = class(TWC)
  Pad0: array[0..567] of Byte;
  F23C: AnsiString;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual; procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual; procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual; procedure V24; virtual; procedure V25; virtual; procedure V26; virtual; procedure V27; virtual; procedure V28; virtual; procedure V29; virtual; procedure V30; virtual; procedure V31; virtual; procedure V32; virtual; procedure V33; virtual; procedure V34; virtual; procedure V35; virtual; procedure V36; virtual; procedure V37; virtual; procedure V38; virtual; procedure V39; virtual; procedure V40; virtual; procedure V41; virtual; procedure V42; virtual; procedure V43; virtual; procedure V44; virtual; procedure V45; virtual; procedure V46; virtual; procedure V47; virtual; procedure V48; virtual; procedure V49; virtual; procedure V50; virtual; procedure V51; virtual; procedure V52; virtual; procedure V53; virtual; procedure V54; virtual; procedure V55; virtual; procedure V56; virtual; procedure V57; virtual; procedure V58; virtual;
  function V59: Integer; virtual;
  procedure dep_0048B474(B: Byte);
  procedure dep_00476C38(B: Byte);
  function dep_0042E9E4: Integer;
  function dep_0042E9B8(I: Integer): TObject;
end;
TV008EE490 = class(TObject)
  function sub_008EE490(const Msg, Title: AnsiString; const Yes, No, OK, Cancel: AnsiString; DlgType: Byte; Buttons: Word): Integer;
end;
function dep_004404F4(const Msg: AnsiString; DlgType: Byte; Buttons: Word): TWD;
implementation
procedure TWC.dep_0048BB64(const S: AnsiString); begin end;
procedure TWD.V0; begin end; procedure TWD.V1; begin end; procedure TWD.V2; begin end; procedure TWD.V3; begin end; procedure TWD.V4; begin end; procedure TWD.V5; begin end; procedure TWD.V6; begin end; procedure TWD.V7; begin end; procedure TWD.V8; begin end; procedure TWD.V9; begin end; procedure TWD.V10; begin end; procedure TWD.V11; begin end; procedure TWD.V12; begin end; procedure TWD.V13; begin end; procedure TWD.V14; begin end; procedure TWD.V15; begin end; procedure TWD.V16; begin end; procedure TWD.V17; begin end; procedure TWD.V18; begin end; procedure TWD.V19; begin end; procedure TWD.V20; begin end; procedure TWD.V21; begin end; procedure TWD.V22; begin end; procedure TWD.V23; begin end; procedure TWD.V24; begin end; procedure TWD.V25; begin end; procedure TWD.V26; begin end; procedure TWD.V27; begin end; procedure TWD.V28; begin end; procedure TWD.V29; begin end; procedure TWD.V30; begin end; procedure TWD.V31; begin end; procedure TWD.V32; begin end; procedure TWD.V33; begin end; procedure TWD.V34; begin end; procedure TWD.V35; begin end; procedure TWD.V36; begin end; procedure TWD.V37; begin end; procedure TWD.V38; begin end; procedure TWD.V39; begin end; procedure TWD.V40; begin end; procedure TWD.V41; begin end; procedure TWD.V42; begin end; procedure TWD.V43; begin end; procedure TWD.V44; begin end; procedure TWD.V45; begin end; procedure TWD.V46; begin end; procedure TWD.V47; begin end; procedure TWD.V48; begin end; procedure TWD.V49; begin end; procedure TWD.V50; begin end; procedure TWD.V51; begin end; procedure TWD.V52; begin end; procedure TWD.V53; begin end; procedure TWD.V54; begin end; procedure TWD.V55; begin end; procedure TWD.V56; begin end; procedure TWD.V57; begin end; procedure TWD.V58; begin end;
function TWD.V59: Integer; begin Result := 0; end;
procedure TWD.dep_0048B474(B: Byte); begin end;
procedure TWD.dep_00476C38(B: Byte); begin end;
function TWD.dep_0042E9E4: Integer; begin Result := 0; end;
function TWD.dep_0042E9B8(I: Integer): TObject; begin Result := nil; end;
function dep_004404F4(const Msg: AnsiString; DlgType: Byte; Buttons: Word): TWD; begin Result := nil; end;
function TV008EE490.sub_008EE490(const Msg, Title: AnsiString; const Yes, No, OK, Cancel: AnsiString; DlgType: Byte; Buttons: Word): Integer;
var Dlg: TWD; I: Integer;
begin
  Dlg := dep_004404F4(Msg, DlgType, Buttons);
  Dlg.dep_0048B474(0);
  Dlg.F23C := '';
  Dlg.dep_00476C38(4);
  Dlg.dep_0048BB64(Title);
  for I := 0 to Dlg.dep_0042E9E4 - 1 do
    if Dlg.dep_0042E9B8(I) is TC004650D4 then
      if TC004650D4(Dlg.dep_0042E9B8(I)).F214 = 6 then TC004650D4(Dlg.dep_0042E9B8(I)).dep_0048BB64(Yes)
      else if TC004650D4(Dlg.dep_0042E9B8(I)).F214 = 7 then TC004650D4(Dlg.dep_0042E9B8(I)).dep_0048BB64(No)
      else if TC004650D4(Dlg.dep_0042E9B8(I)).F214 = 1 then TC004650D4(Dlg.dep_0042E9B8(I)).dep_0048BB64(OK)
      else if TC004650D4(Dlg.dep_0042E9B8(I)).F214 = 2 then TC004650D4(Dlg.dep_0042E9B8(I)).dep_0048BB64(Cancel);
  Result := Dlg.V59;
  Dlg.Free;
end;
end.
