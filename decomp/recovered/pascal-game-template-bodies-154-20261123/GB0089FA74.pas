unit GB0089FA74;
interface
type
  TSh = (ssA, ssB, ssC, ssD, ssE, ssF, ssG);
  TShiftState = set of TSh;
  TItem = class(TObject)
    F4: Integer;
    procedure V0; virtual;
    procedure V4; virtual;
    procedure V8; virtual;
    procedure VC; virtual;
    procedure V10; virtual;
    procedure V14; virtual;
    procedure V18; virtual;
    function GetText: string; virtual;
  end;
  TStr = class(TObject)
    procedure V0; virtual;
    procedure V4; virtual;
    procedure V8; virtual;
    procedure VC; virtual;
    procedure V10; virtual;
    function GetCount: Integer; virtual;
    function GetObj(I: Integer): TItem; virtual;
  end;
  TLB0 = class(TObject)
    Pad0: array[0..$218-5] of Byte;
    Items: TStr;
    procedure V0; virtual;
    procedure V4; virtual;
    procedure V8; virtual;
    procedure VC; virtual;
    procedure V10; virtual;
    procedure V14; virtual;
    procedure V18; virtual;
    procedure V1C; virtual;
    procedure V20; virtual;
    procedure V24; virtual;
    procedure V28; virtual;
    procedure V2C; virtual;
    procedure V30; virtual;
    procedure V34; virtual;
    procedure V38; virtual;
    procedure V3C; virtual;
    procedure V40; virtual;
    procedure V44; virtual;
    procedure V48; virtual;
    procedure V4C; virtual;
    procedure V50; virtual;
    procedure V54; virtual;
    procedure V58; virtual;
    procedure V5C; virtual;
    procedure V60; virtual;
    procedure V64; virtual;
    procedure V68; virtual;
    procedure V6C; virtual;
    procedure V70; virtual;
    procedure V74; virtual;
    procedure V78; virtual;
    procedure V7C; virtual;
    procedure V80; virtual;
    procedure V84; virtual;
    procedure V88; virtual;
    procedure V8C; virtual;
    procedure V90; virtual;
    procedure V94; virtual;
    procedure V98; virtual;
    procedure V9C; virtual;
    procedure VA0; virtual;
    procedure VA4; virtual;
    procedure VA8; virtual;
    procedure VAC; virtual;
    procedure VB0; virtual;
    procedure VB4; virtual;
    procedure VB8; virtual;
    procedure VBC; virtual;
    procedure VC0; virtual;
    procedure VC4; virtual;
    procedure VC8; virtual;
    function GetItemIndex: Integer; virtual;
    procedure SetItemIndex(V: Integer); virtual;
  end;
  TLB = class(TLB0)
    function GetItemIndex: Integer; override;
    procedure SetItemIndex(V: Integer); override;
  end;
  TX = class(TObject)
    Pad0: array[0..$2F8-5] of Byte;
    F2F8: TLB;
    procedure dep_008A0244(A: Integer; const S: string);
    procedure dep_008A02B4;
    procedure sub_0089FA74(Sender: TObject; var Key: Word; Shift: TShiftState);
  end;
function dep_0043A1F4(A, B: Integer): Integer;
function dep_0043A13C(A, B: Integer): Integer;
implementation
procedure TItem.V0; begin end;
procedure TItem.V4; begin end;
procedure TItem.V8; begin end;
procedure TItem.VC; begin end;
procedure TItem.V10; begin end;
procedure TItem.V14; begin end;
procedure TItem.V18; begin end;
function TItem.GetText: string; begin end;
procedure TStr.V0; begin end;
procedure TStr.V4; begin end;
procedure TStr.V8; begin end;
procedure TStr.VC; begin end;
procedure TStr.V10; begin end;
function TStr.GetCount: Integer; begin end;
function TStr.GetObj(I: Integer): TItem; begin end;
procedure TLB0.V0; begin end;
procedure TLB0.V4; begin end;
procedure TLB0.V8; begin end;
procedure TLB0.VC; begin end;
procedure TLB0.V10; begin end;
procedure TLB0.V14; begin end;
procedure TLB0.V18; begin end;
procedure TLB0.V1C; begin end;
procedure TLB0.V20; begin end;
procedure TLB0.V24; begin end;
procedure TLB0.V28; begin end;
procedure TLB0.V2C; begin end;
procedure TLB0.V30; begin end;
procedure TLB0.V34; begin end;
procedure TLB0.V38; begin end;
procedure TLB0.V3C; begin end;
procedure TLB0.V40; begin end;
procedure TLB0.V44; begin end;
procedure TLB0.V48; begin end;
procedure TLB0.V4C; begin end;
procedure TLB0.V50; begin end;
procedure TLB0.V54; begin end;
procedure TLB0.V58; begin end;
procedure TLB0.V5C; begin end;
procedure TLB0.V60; begin end;
procedure TLB0.V64; begin end;
procedure TLB0.V68; begin end;
procedure TLB0.V6C; begin end;
procedure TLB0.V70; begin end;
procedure TLB0.V74; begin end;
procedure TLB0.V78; begin end;
procedure TLB0.V7C; begin end;
procedure TLB0.V80; begin end;
procedure TLB0.V84; begin end;
procedure TLB0.V88; begin end;
procedure TLB0.V8C; begin end;
procedure TLB0.V90; begin end;
procedure TLB0.V94; begin end;
procedure TLB0.V98; begin end;
procedure TLB0.V9C; begin end;
procedure TLB0.VA0; begin end;
procedure TLB0.VA4; begin end;
procedure TLB0.VA8; begin end;
procedure TLB0.VAC; begin end;
procedure TLB0.VB0; begin end;
procedure TLB0.VB4; begin end;
procedure TLB0.VB8; begin end;
procedure TLB0.VBC; begin end;
procedure TLB0.VC0; begin end;
procedure TLB0.VC4; begin end;
procedure TLB0.VC8; begin end;
function TLB0.GetItemIndex: Integer; begin end;
function TLB.GetItemIndex: Integer; begin end;
procedure TLB0.SetItemIndex(V: Integer); begin end;
procedure TLB.SetItemIndex(V: Integer); begin end;
procedure TX.dep_008A0244(A: Integer; const S: string); begin end;
procedure TX.dep_008A02B4; begin end;
function dep_0043A1F4(A, B: Integer): Integer; begin Result := 0; end;
function dep_0043A13C(A, B: Integer): Integer; begin Result := 0; end;
procedure TX.sub_0089FA74(Sender: TObject; var Key: Word; Shift: TShiftState);
var It: TItem;
begin
  if Key = 13 then
  begin
    Key := 0;
    if F2F8.GetItemIndex >= 0 then
    begin
      It := F2F8.Items.GetObj(F2F8.GetItemIndex);
      if It <> nil then
        dep_008A0244(It.F4, It.GetText);
    end;
    dep_008A02B4;
  end
  else if Key = 27 then
  begin
    Key := 0;
    dep_008A02B4;
  end
  else if Key = 38 then
  begin
    if F2F8.GetItemIndex > 0 then
      F2F8.SetItemIndex(F2F8.GetItemIndex - 1)
    else
      F2F8.SetItemIndex(dep_0043A1F4(F2F8.Items.GetCount - 1, F2F8.GetItemIndex));
    Key := 0;
  end
  else if Key = 40 then
  begin
    if F2F8.GetItemIndex < F2F8.Items.GetCount - 1 then
      F2F8.SetItemIndex(F2F8.GetItemIndex + 1)
    else
      F2F8.SetItemIndex(dep_0043A13C(F2F8.Items.GetCount - 1, 0));
    Key := 0;
  end;
end;

end.
