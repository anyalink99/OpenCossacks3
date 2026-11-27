unit GB008EB1F0;
{$G+}
interface
uses SysUtils, Math, GC008EB1F0;
type
TBevelEdges = set of (beLeft, beTop, beRight, beBottom);
TFontS = class(TObject)
  procedure dep_00431A74(const Value: string);
  property Name: string write dep_00431A74;
end;
TScrollBarS = class(TObject)
  Pad0: array[0..$1D-5] of Byte;
  Tracking: Boolean;
  Pad1: Byte;
  Smooth: Boolean;
end;
TItemsS = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  function GetCount: Integer; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  function Add(const S: WideString): Integer; virtual;
end;
TNotifyEvent = procedure(Sender: TObject) of object;
TC004871B4 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  Tag: Integer;
  Pad1: array[0..$40-$10-1] of Byte;
  FLeft: Integer;
  FTop: Integer;
  FWidth: Integer;
  FHeight: Integer;
  Pad2: array[0..$68-$50-1] of Byte;
  Font: TFontS;
  Pad3: array[0..$80-$6C-1] of Byte;
  Hint: string;
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure SetName(const Value: string); virtual;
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
  procedure SetAutoSize(Value: Boolean); virtual;
  procedure V60; virtual;
  procedure V64; virtual;
  procedure SetParent(AParent: TC004871B4); virtual;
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
  procedure VCC; virtual;
  procedure SetItemIndex(Value: Integer); virtual;
  procedure VD4; virtual;
  procedure VD8; virtual;
  procedure VDC; virtual;
  procedure VE0; virtual;
  procedure VE4; virtual;
  procedure VE8; virtual;
  procedure VEC; virtual;
  procedure VF0; virtual;
  procedure VF4; virtual;
  procedure VF8; virtual;
  procedure VFC; virtual;
  procedure V100; virtual;
  procedure V104; virtual;
  procedure V108; virtual;
  procedure V10C; virtual;
  procedure V110; virtual;
  procedure V114; virtual;
  procedure V118(Value: Byte); virtual;
  procedure V11C; virtual;
  procedure V120; virtual;
  procedure AddItem(const Item: WideString; Data: Integer); virtual;
  function dep_00492324: Integer;
  procedure dep_0048FA58(Value: Integer);
  procedure dep_0048B27C(Value: Integer);
  procedure dep_0048B2A0(Value: Integer);
  procedure dep_0048B2C8(Value: Integer);
  procedure dep_0048B2EC(Value: Integer);
  procedure dep_0048BC84(Value: Boolean);
  function dep_0042E8C8(const AName: string): TC004871B4;
  property Left: Integer read FLeft write dep_0048B27C;
  property Top: Integer read FTop write dep_0048B2A0;
  property Width: Integer read FWidth write dep_0048B2C8;
  property Height: Integer read FHeight write dep_0048B2EC;
  property ShowHint: Boolean write dep_0048BC84;
end;
TC0047108C = class(TC004871B4)
  Pad4: array[0..$208-$84-1] of Byte;
  HorzScrollBar: TScrollBarS;
  VertScrollBar: TScrollBarS;
  constructor dep_00474D0C(AOwner: TC004871B4);
  procedure dep_0048B020(Value: Byte);
  procedure dep_0049307C(Value: TBevelEdges);
  procedure dep_00493038(Index: Integer; Value: Byte);
  procedure dep_004930AC(Value: Byte);
end;
TC008DC13C = class(TC004871B4)
  constructor dep_00468020(AOwner: TC004871B4);
  procedure dep_008DF924(const Value: WideString);
  procedure dep_00468424(Value: Boolean);
end;
TC0044171C = class(TC004871B4)
  constructor dep_004440C0(AOwner: TC004871B4);
  procedure dep_00444148(Value: Byte);
end;
TC008E581C = class(TC004871B4)
  Pad4: array[0..$120-$84-1] of Byte;
  OnClick: TNotifyEvent;
  constructor dep_00448200(AOwner: TC004871B4);
  procedure dep_008E62DC(const Value: WideString);
end;
TC008D99C8 = class(TC004871B4)
  Pad4: array[0..$218-$84-1] of Byte;
  OnChange: TNotifyEvent;
  constructor dep_00468668(AOwner: TC004871B4);
  procedure dep_008DCEFC(const Value: WideString);
end;
TC008DA7E8 = class(TC004871B4)
  Pad4: array[0..$218-$84-1] of Byte;
  OnChange: TNotifyEvent;
  constructor dep_008DE364(AOwner: TC004871B4);
  function dep_008DE714: TItemsS;
  property Items: TItemsS read dep_008DE714;
end;
TC0044D7B4 = class(TC004871B4)
  Pad4: array[0..$238-$84-1] of Byte;
  OnChange: TNotifyEvent;
  constructor dep_0045341C(AOwner: TC004871B4);
  procedure dep_00453A40(Value: Integer);
  procedure dep_0045394C(Value: Integer);
  procedure dep_00453930(Value: Integer);
  procedure dep_00453964(Value: Integer);
  procedure dep_0045391C(Value: Integer);
end;
TXNode = class(TObject)
  function dep_00896BAC(const Name, Def: string): string;
  function dep_00896A8C(const Name: string; Def: Integer): Integer;
  function dep_008959F8(const Name: string): TXNode;
  function dep_00896B1C(const Name: string; Def: Single): Single;
  function dep_008959B0: Integer;
  function dep_00895D5C(Index: Integer): TXNode;
  function dep_008984F0(const S: string): Integer;
end;
TSettings = class(TObject)
  function dep_008EA368(const Key: string): WideString;
  procedure dep_008EB1E8(Sender: TObject);
  procedure dep_008EDF84(Sender: TObject);
  procedure sub_008EB1F0(Node: TXNode; Parent: TC004871B4; Cur, Defaults, Keys: TXNode);
end;
function dep_006E9C60(const Name: string): Integer; stdcall;
procedure dep_006AEAC0(A, B, C: Integer); stdcall;
function dep_006EB028(H: Integer): Integer; stdcall;
function dep_006EA174(H, I: Integer): Integer; stdcall;
function dep_006EAA78(const Key: string): Integer; stdcall;
function dep_006EA9A8(const Key: string): string; stdcall;
procedure dep_006EA0E8(H: Integer); stdcall;
procedure dep_006E9D0C(H: Integer); stdcall;
function dep_0057A4BC(W, H, Bits, Freq: Integer): Word;
function dep_0089A5D4(const S: string; Def: Extended): Extended;
function dep_004A6A5C(X: Single): Integer;
implementation
procedure TFontS.dep_00431A74(const Value: string); begin end;
procedure TItemsS.V00; begin end; procedure TItemsS.V04; begin end; procedure TItemsS.V08; begin end;
procedure TItemsS.V0C; begin end; procedure TItemsS.V10; begin end;
function TItemsS.GetCount: Integer; begin Result := 0; end;
procedure TItemsS.V18; begin end; procedure TItemsS.V1C; begin end; procedure TItemsS.V20; begin end;
procedure TItemsS.V24; begin end; procedure TItemsS.V28; begin end; procedure TItemsS.V2C; begin end;
procedure TItemsS.V30; begin end; procedure TItemsS.V34; begin end;
function TItemsS.Add(const S: WideString): Integer; begin Result := 0; end;
procedure TC004871B4.V00; begin end;
procedure TC004871B4.V04; begin end;
procedure TC004871B4.V08; begin end;
procedure TC004871B4.V0C; begin end;
procedure TC004871B4.V10; begin end;
procedure TC004871B4.V14; begin end;
procedure TC004871B4.SetName(const Value: string); begin end;
procedure TC004871B4.V1C; begin end;
procedure TC004871B4.V20; begin end;
procedure TC004871B4.V24; begin end;
procedure TC004871B4.V28; begin end;
procedure TC004871B4.V2C; begin end;
procedure TC004871B4.V30; begin end;
procedure TC004871B4.V34; begin end;
procedure TC004871B4.V38; begin end;
procedure TC004871B4.V3C; begin end;
procedure TC004871B4.V40; begin end;
procedure TC004871B4.V44; begin end;
procedure TC004871B4.V48; begin end;
procedure TC004871B4.V4C; begin end;
procedure TC004871B4.V50; begin end;
procedure TC004871B4.V54; begin end;
procedure TC004871B4.V58; begin end;
procedure TC004871B4.SetAutoSize(Value: Boolean); begin end;
procedure TC004871B4.V60; begin end;
procedure TC004871B4.V64; begin end;
procedure TC004871B4.SetParent(AParent: TC004871B4); begin end;
procedure TC004871B4.V6C; begin end;
procedure TC004871B4.V70; begin end;
procedure TC004871B4.V74; begin end;
procedure TC004871B4.V78; begin end;
procedure TC004871B4.V7C; begin end;
procedure TC004871B4.V80; begin end;
procedure TC004871B4.V84; begin end;
procedure TC004871B4.V88; begin end;
procedure TC004871B4.V8C; begin end;
procedure TC004871B4.V90; begin end;
procedure TC004871B4.V94; begin end;
procedure TC004871B4.V98; begin end;
procedure TC004871B4.V9C; begin end;
procedure TC004871B4.VA0; begin end;
procedure TC004871B4.VA4; begin end;
procedure TC004871B4.VA8; begin end;
procedure TC004871B4.VAC; begin end;
procedure TC004871B4.VB0; begin end;
procedure TC004871B4.VB4; begin end;
procedure TC004871B4.VB8; begin end;
procedure TC004871B4.VBC; begin end;
procedure TC004871B4.VC0; begin end;
procedure TC004871B4.VC4; begin end;
procedure TC004871B4.VC8; begin end;
procedure TC004871B4.VCC; begin end;
procedure TC004871B4.SetItemIndex(Value: Integer); begin end;
procedure TC004871B4.VD4; begin end;
procedure TC004871B4.VD8; begin end;
procedure TC004871B4.VDC; begin end;
procedure TC004871B4.VE0; begin end;
procedure TC004871B4.VE4; begin end;
procedure TC004871B4.VE8; begin end;
procedure TC004871B4.VEC; begin end;
procedure TC004871B4.VF0; begin end;
procedure TC004871B4.VF4; begin end;
procedure TC004871B4.VF8; begin end;
procedure TC004871B4.VFC; begin end;
procedure TC004871B4.V100; begin end;
procedure TC004871B4.V104; begin end;
procedure TC004871B4.V108; begin end;
procedure TC004871B4.V10C; begin end;
procedure TC004871B4.V110; begin end;
procedure TC004871B4.V114; begin end;
procedure TC004871B4.V118(Value: Byte); begin end;
procedure TC004871B4.V11C; begin end;
procedure TC004871B4.V120; begin end;
procedure TC004871B4.AddItem(const Item: WideString; Data: Integer); begin end;
function TC004871B4.dep_00492324: Integer; begin Result := 0; end;
procedure TC004871B4.dep_0048FA58(Value: Integer); begin end;
procedure TC004871B4.dep_0048B27C(Value: Integer); begin end;
procedure TC004871B4.dep_0048B2A0(Value: Integer); begin end;
procedure TC004871B4.dep_0048B2C8(Value: Integer); begin end;
procedure TC004871B4.dep_0048B2EC(Value: Integer); begin end;
procedure TC004871B4.dep_0048BC84(Value: Boolean); begin end;
function TC004871B4.dep_0042E8C8(const AName: string): TC004871B4; begin Result := nil; end;
constructor TC0047108C.dep_00474D0C(AOwner: TC004871B4); begin end;
procedure TC0047108C.dep_0048B020(Value: Byte); begin end;
procedure TC0047108C.dep_0049307C(Value: TBevelEdges); begin end;
procedure TC0047108C.dep_00493038(Index: Integer; Value: Byte); begin end;
procedure TC0047108C.dep_004930AC(Value: Byte); begin end;
constructor TC008DC13C.dep_00468020(AOwner: TC004871B4); begin end;
procedure TC008DC13C.dep_008DF924(const Value: WideString); begin end;
procedure TC008DC13C.dep_00468424(Value: Boolean); begin end;
constructor TC0044171C.dep_004440C0(AOwner: TC004871B4); begin end;
procedure TC0044171C.dep_00444148(Value: Byte); begin end;
constructor TC008E581C.dep_00448200(AOwner: TC004871B4); begin end;
procedure TC008E581C.dep_008E62DC(const Value: WideString); begin end;
constructor TC008D99C8.dep_00468668(AOwner: TC004871B4); begin end;
procedure TC008D99C8.dep_008DCEFC(const Value: WideString); begin end;
constructor TC008DA7E8.dep_008DE364(AOwner: TC004871B4); begin end;
function TC008DA7E8.dep_008DE714: TItemsS; begin Result := nil; end;
constructor TC0044D7B4.dep_0045341C(AOwner: TC004871B4); begin end;
procedure TC0044D7B4.dep_00453A40(Value: Integer); begin end;
procedure TC0044D7B4.dep_0045394C(Value: Integer); begin end;
procedure TC0044D7B4.dep_00453930(Value: Integer); begin end;
procedure TC0044D7B4.dep_00453964(Value: Integer); begin end;
procedure TC0044D7B4.dep_0045391C(Value: Integer); begin end;
function TXNode.dep_00896BAC(const Name, Def: string): string; begin Result := ''; end;
function TXNode.dep_00896A8C(const Name: string; Def: Integer): Integer; begin Result := 0; end;
function TXNode.dep_008959F8(const Name: string): TXNode; begin Result := nil; end;
function TXNode.dep_00896B1C(const Name: string; Def: Single): Single; begin Result := 0; end;
function TXNode.dep_008959B0: Integer; begin Result := 0; end;
function TXNode.dep_00895D5C(Index: Integer): TXNode; begin Result := nil; end;
function TXNode.dep_008984F0(const S: string): Integer; begin Result := 0; end;
function TSettings.dep_008EA368(const Key: string): WideString; begin Result := ''; end;
procedure TSettings.dep_008EB1E8(Sender: TObject); begin end;
procedure TSettings.dep_008EDF84(Sender: TObject); begin end;
function dep_006E9C60(const Name: string): Integer; stdcall; begin Result := 0; end;
procedure dep_006AEAC0(A, B, C: Integer); stdcall; begin end;
function dep_006EB028(H: Integer): Integer; stdcall; begin Result := 0; end;
function dep_006EA174(H, I: Integer): Integer; stdcall; begin Result := 0; end;
function dep_006EAA78(const Key: string): Integer; stdcall; begin Result := 0; end;
function dep_006EA9A8(const Key: string): string; stdcall; begin Result := ''; end;
procedure dep_006EA0E8(H: Integer); stdcall; begin end;
procedure dep_006E9D0C(H: Integer); stdcall; begin end;
function dep_0057A4BC(W, H, Bits, Freq: Integer): Word; begin Result := 0; end;
function dep_0089A5D4(const S: string; Def: Extended): Extended; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
const
  DefFont = 'Tahoma';

procedure TSettings.sub_008EB1F0(Node: TXNode; Parent: TC004871B4; Cur, Defaults, Keys: TXNode);
var
  I, Mode: Integer;
  Gui: TXNode;
  H: Integer;
  CtlName, Value, Cls: string;
  Sel: Integer;
  SB: TC0047108C;
  C: TObject;
  L: TC008DC13C;
begin
  if (Parent.Tag <> 0) and (TObject(Parent.Tag) is TC0047108C) then
    SB := TC0047108C(Parent.Tag)
  else
  begin
    SB := TC0047108C.dep_00474D0C(Parent);
    SB.SetParent(Parent);
    SB.dep_0048FA58(Parent.dep_00492324);
    SB.SetName('ScrollBox');
    SB.dep_0048B020(5);
    SB.dep_0049307C([]);
    SB.dep_00493038(0, 0);
    SB.dep_004930AC(0);
    SB.dep_00493038(1, 0);
    SB.HorzScrollBar.Smooth := True;
    SB.VertScrollBar.Smooth := True;
    SB.HorzScrollBar.Tracking := True;
    SB.VertScrollBar.Tracking := True;
    Parent.Tag := Integer(SB);
  end;
  CtlName := StringReplace(Node.dep_00896BAC('Name', ''), '.', '_', [rfReplaceAll, rfIgnoreCase]);
  Gui := Node.dep_008959F8('Gui');
  C := SB.dep_0042E8C8(CtlName);
  if (C <> nil) or (Gui = nil) then
    Exit;
  Cls := Gui.dep_00896BAC('Class', '');
  if SameText(Cls, 'label') then
  begin
    C := TC008DC13C.dep_00468020(SB);
    with TC008DC13C(C) do
    begin
      Font.Name := DefFont;
      SetAutoSize(True);
    end;
  end
  else if SameText(Cls, 'bevelbox') then
  begin
    C := TC0044171C.dep_004440C0(SB);
    TC0044171C(C).dep_00444148(0);
  end
  else if SameText(Cls, 'bevelline') then
  begin
    C := TC0044171C.dep_004440C0(SB);
    TC0044171C(C).dep_00444148(2);
  end
  else if SameText(Cls, 'button') then
  begin
    C := TC008E581C.dep_00448200(SB);
    TC008E581C(C).Font.Name := DefFont;
  end
  else if SameText(Cls, 'edit') then
  begin
    C := TC008D99C8.dep_00468668(SB);
    TC008D99C8(C).Font.Name := DefFont;
  end
  else if SameText(Cls, 'list') then
  begin
    C := TC008DA7E8.dep_008DE364(SB);
    TC008DA7E8(C).Font.Name := DefFont;
  end
  else if SameText(Cls, 'slider') then
    C := TC0044D7B4.dep_0045341C(SB)
  else if SameText(Cls, 'screenres') then
  begin
    C := TC008DA7E8.dep_008DE364(SB);
    TC008DA7E8(C).Font.Name := DefFont;
  end;
  if C is TC004871B4 then
  begin
    with TC004871B4(C) do
    begin
      SetParent(SB);
      SetName(CtlName);
      Height := Gui.dep_00896A8C('Height', 21);
      Width := Gui.dep_00896A8C('Width', Width);
      Left := Gui.dep_00896A8C('Left', 210);
      Top := Gui.dep_00896A8C('Top', Top);
      Tag := Integer(Node);
      Hint := Cls;
      ShowHint := False;
      if C is TC008DC13C then
        TC008DC13C(C).dep_008DF924(Self.dep_008EA368(Gui.dep_00896BAC('LabelCaption', '')))
      else if C is TC008E581C then
      begin
        TC008E581C(C).dep_008E62DC(Self.dep_008EA368(Gui.dep_00896BAC('ButtonCaption', '')));
        TC008E581C(C).OnClick := Self.dep_008EDF84;
      end
      else if C is TC008D99C8 then
        TC008D99C8(C).dep_008DCEFC('')
      else if C is TC008DA7E8 then
      begin
        V118(2);
        Top := Top - 2;
      end
      else if C is TC0044D7B4 then
      begin
        TC0044D7B4(C).dep_00453A40(10);
        TC0044D7B4(C).dep_0045394C(dep_004A6A5C(Node.dep_00896B1C('values.max', 0) * 100));
        TC0044D7B4(C).dep_00453930(dep_004A6A5C(Node.dep_00896B1C('values.min', 0) * 100));
        TC0044D7B4(C).dep_00453964(10);
      end;
    end;
    if Gui.dep_00896BAC('Caption', '') <> '' then
    begin
      L := TC008DC13C.dep_00468020(SB);
      L.Font.Name := DefFont;
      L.SetParent(SB);
      L.dep_008DF924(Self.dep_008EA368(Gui.dep_00896BAC('caption', '')));
      L.SetAutoSize(False);
      with TC004871B4(C) do
      begin
        L.Width := Left - 15;
        L.dep_00468424(True);
        L.Left := 0;
        L.Top := Gui.dep_00896A8C('Top', Top);
      end;
    end;
    if SameText(Cls, 'screenres') then
    begin
      H := dep_006E9C60('_scrres');
      dep_006AEAC0(0, 1024, 768);
      Sel := 0;
      if Cur <> nil then
        Cur := Cur.dep_008959F8(Node.dep_00896BAC('Name', ''));
      if (Cur = nil) or (Cur.dep_00896A8C('Width', 0) = 0) or (Cur.dep_00896A8C('Height', 0) = 0) or
        (Cur.dep_00896A8C('Frequency', 0) = 0) then
        Mode := dep_0057A4BC(dep_00903874^.Width, dep_00903874^.Height, 32, dep_00903874^.Freq)
      else
        Mode := dep_0057A4BC(Cur.dep_00896A8C('Width', 0), Cur.dep_00896A8C('Height', 0), 32, Cur.dep_00896A8C('Frequency', 0));
      for I := 0 to dep_006EB028(H) - 1 do
      begin
        dep_006EA174(H, I);
        TC008DA7E8(C).AddItem(dep_006EA9A8('Width') + ' x ' + dep_006EA9A8('Height') + ' ' + dep_006EA9A8('MaxFrequency') + 'HZ', dep_006EAA78('Index'));
        if dep_006EAA78('Index') = Mode then
          Sel := TC008DA7E8(C).Items.GetCount - 1;
      end;
      dep_006EA0E8(H);
      dep_006AEAC0(1, 1024, 768);
      for I := 0 to dep_006EB028(H) - 1 do
      begin
        dep_006EA174(H, I);
        TC008DA7E8(C).AddItem('WS ' + dep_006EA9A8('Width') + ' x ' + dep_006EA9A8('Height') + ' ' + dep_006EA9A8('MaxFrequency') + 'HZ', dep_006EAA78('Index'));
        if dep_006EAA78('Index') = Mode then
          Sel := TC008DA7E8(C).Items.GetCount - 1;
      end;
      dep_006E9D0C(H);
      with TC008DA7E8(C) do
      begin
        SetItemIndex(Min(Items.GetCount - 1, Sel));
        OnChange := Self.dep_008EB1E8;
      end;
    end
    else
    begin
      Gui := Node.dep_008959F8('Values');
      if Gui = nil then
        Exit;
      Value := '';
      if (Cur <> nil) and (Cur.dep_008959B0 > 0) then
        Value := Cur.dep_00896BAC(Node.dep_00896BAC('Name', ''), '')
      else if (Keys <> nil) and (Keys.dep_008984F0(Node.dep_00896BAC('Name', '')) <> -1) then
        Value := Self.dep_008EA368(Defaults.dep_00896BAC(Node.dep_00896BAC('Name', ''), ''))
      else
        Value := Defaults.dep_00896BAC(Node.dep_00896BAC('Name', ''), '');
      if C is TC008DA7E8 then
      begin
        Mode := -1;
        for I := 0 to Gui.dep_008959B0 - 1 do
        begin
          TC008DA7E8(C).Items.Add(Self.dep_008EA368(Gui.dep_00895D5C(I).dep_00896BAC('key', '')));
          if SameText(Gui.dep_00895D5C(I).dep_00896BAC('value', ''), Value) then
            Mode := I;
        end;
        with TC008DA7E8(C) do
        begin
          SetItemIndex(Min(Items.GetCount - 1, Max(0, Mode)));
          OnChange := Self.dep_008EB1E8;
        end;
      end
      else if C is TC0044D7B4 then
        with TC0044D7B4(C) do
        begin
          dep_0045391C(dep_004A6A5C(dep_0089A5D4(Value, 0) * 100 / (Node.dep_00896B1C('values.max', 100) - Node.dep_00896B1C('values.min', 0))));
          OnChange := Self.dep_008EB1E8;
        end
      else if C is TC008D99C8 then
        with TC008D99C8(C) do
        begin
          dep_008DCEFC(Value);
          OnChange := Self.dep_008EB1E8;
        end;
    end;
  end;
end;
end.
