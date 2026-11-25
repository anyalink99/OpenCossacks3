unit GB008EAD44;
interface
type
TCmp = class(TObject)
  Pad0: array[0..$214-5] of Byte;
  F214: Integer;
  Pad1: array[0..$23C-$218-1] of Byte;
  F23C: AnsiString;
  procedure dep_0048BB64(const S: AnsiString);
end;
TC004650D4 = class(TCmp)
end;
TF = class(TCmp)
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
  function ShowModal: Integer; virtual;
  procedure dep_0048B474(P: TObject);
  procedure dep_00476C38(B: Byte);
  function dep_0042E9E4: Integer;
  function dep_0042E9B8(I: Integer): TCmp;
end;
TV = class(TObject)
  function dep_008EA368(const Key: AnsiString): WideString;
  function sub_008EAD44(const Msg, Caption: AnsiString; DlgType: Byte; Buttons: Word): Integer;
end;
function dep_004404F4(const Msg: AnsiString; DlgType: Byte; Buttons: Word): TF;
implementation
procedure TCmp.dep_0048BB64(const S: AnsiString); begin end;
procedure TF.V0; begin end;
procedure TF.V1; begin end;
procedure TF.V2; begin end;
procedure TF.V3; begin end;
procedure TF.V4; begin end;
procedure TF.V5; begin end;
procedure TF.V6; begin end;
procedure TF.V7; begin end;
procedure TF.V8; begin end;
procedure TF.V9; begin end;
procedure TF.V10; begin end;
procedure TF.V11; begin end;
procedure TF.V12; begin end;
procedure TF.V13; begin end;
procedure TF.V14; begin end;
procedure TF.V15; begin end;
procedure TF.V16; begin end;
procedure TF.V17; begin end;
procedure TF.V18; begin end;
procedure TF.V19; begin end;
procedure TF.V20; begin end;
procedure TF.V21; begin end;
procedure TF.V22; begin end;
procedure TF.V23; begin end;
procedure TF.V24; begin end;
procedure TF.V25; begin end;
procedure TF.V26; begin end;
procedure TF.V27; begin end;
procedure TF.V28; begin end;
procedure TF.V29; begin end;
procedure TF.V30; begin end;
procedure TF.V31; begin end;
procedure TF.V32; begin end;
procedure TF.V33; begin end;
procedure TF.V34; begin end;
procedure TF.V35; begin end;
procedure TF.V36; begin end;
procedure TF.V37; begin end;
procedure TF.V38; begin end;
procedure TF.V39; begin end;
procedure TF.V40; begin end;
procedure TF.V41; begin end;
procedure TF.V42; begin end;
procedure TF.V43; begin end;
procedure TF.V44; begin end;
procedure TF.V45; begin end;
procedure TF.V46; begin end;
procedure TF.V47; begin end;
procedure TF.V48; begin end;
procedure TF.V49; begin end;
procedure TF.V50; begin end;
procedure TF.V51; begin end;
procedure TF.V52; begin end;
procedure TF.V53; begin end;
procedure TF.V54; begin end;
procedure TF.V55; begin end;
procedure TF.V56; begin end;
procedure TF.V57; begin end;
procedure TF.V58; begin end;
function TF.ShowModal: Integer; begin Result := 0; end;
procedure TF.dep_0048B474(P: TObject); begin end;
procedure TF.dep_00476C38(B: Byte); begin end;
function TF.dep_0042E9E4: Integer; begin Result := 0; end;
function TF.dep_0042E9B8(I: Integer): TCmp; begin Result := nil; end;
function TV.dep_008EA368(const Key: AnsiString): WideString; begin end;
function dep_004404F4(const Msg: AnsiString; DlgType: Byte; Buttons: Word): TF; begin Result := nil; end;
function TV.sub_008EAD44(const Msg, Caption: AnsiString; DlgType: Byte; Buttons: Word): Integer;
var F: TF; I: Integer;
begin
  F := dep_004404F4(Msg, DlgType, Buttons);
  F.dep_0048B474(nil);
  F.F23C := '';
  F.dep_00476C38(4);
  F.dep_0048BB64(Caption);
  for I := 0 to F.dep_0042E9E4 - 1 do
    if F.dep_0042E9B8(I) is TC004650D4 then begin
      if F.dep_0042E9B8(I).F214 = 6 then
        F.dep_0042E9B8(I).dep_0048BB64(dep_008EA368('CFG.BTN.YES'))
      else if F.dep_0042E9B8(I).F214 = 7 then
        F.dep_0042E9B8(I).dep_0048BB64(dep_008EA368('CFG.BTN.NO'))
      else if F.dep_0042E9B8(I).F214 = 1 then
        F.dep_0042E9B8(I).dep_0048BB64(dep_008EA368('CFG.BTN.OK'))
      else if F.dep_0042E9B8(I).F214 = 2 then
        F.dep_0042E9B8(I).dep_0048BB64(dep_008EA368('CFG.BTN.CANCEL'));
    end;
  Result := F.ShowModal;
  F.Free;
end;

end.
