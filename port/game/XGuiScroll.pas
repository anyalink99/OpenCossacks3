unit XGuiScroll;
{$I oc3.inc}

{ The GUI scroll bars (unit XGuiScroll). Translated from this repository's decomp/ recovery and checked against the
  game binary (all bodies; float expressions keep the original x87 evaluation in Extended). }

interface

uses Classes, Controls, OSWMisc, OSWScene, OSWGui, OSWTexture, XButton;

type
  TXGuiScroll = class(TOSWImageGuiControl)
  public   { PORT: read by XDScriptGui / XGuiLayer }
    FThumb: TXButton;                            { 268 }
    FIncButton: TXButton;                        { 26C }
    FDecButton: TXButton;                        { 270 }
    FPosition: Single;                           { 274 }
    FStep: Integer;                              { 278 }
    FDragCursor: Integer;                        { 27C }
    FDragPosition: Single;                       { 280 }
    FOnChange: TNotifyEvent;                     { 288 }
    FHorizontal: Boolean;                        { 290 }
    FScrollSpeed: Single;                        { 294 }
  public
    constructor Create(AOwner: TComponent); override;                                    { 0x5A82A0 }
    destructor Destroy; override;                                                        { 0x5A833C }
    procedure Sub_00890850(const progressTime: TProgressTimes); override;                  { 0x5A8364 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; { 0x5A83E4 }
    procedure Sub_0086C830(Value: TOSWMaterialLibrary); override;                         { 0x5A8D1C }
    procedure Sub_005A8664(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState; X, Y: Integer); { thumb down }
    procedure Sub_005A86D8(Sender: TObject);                                             { button click }
    procedure Sub_005A87F8(Sender: TObject; Shift: TShiftState; X, Y: Integer);          { thumb drag }
    procedure Sub_005A8A1C(Source: TXButton; AutoAlign: Boolean);                        { set the inc button }
    procedure Sub_005A8AC4(Source: TXButton; AutoAlign: Boolean);                        { set the thumb }
    procedure Sub_005A8B6C(Source: TXButton; AutoAlign: Boolean);                        { set the dec button }
    function Sub_005A8C14: Single;                                                       { relative position }
    procedure Sub_005A8C70(Value: Single);                                               { set relative position }
  end;

  TXGuiHScroll = class(TXGuiScroll)
  public
    constructor Create(AOwner: TComponent); override;                                    { 0x5A8D60 }
  end;

  TXGuiVScroll = class(TXGuiScroll)
  public
    constructor Create(AOwner: TComponent); override;                                    { 0x5A8D9C }
  end;

implementation

function Ext(V: Extended): Extended; inline;
begin
  Result := V;
end;

{ 0x5A82A0 }
constructor TXGuiScroll.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FStep := 10;
  FThumb := TXButton(Sub_004C9EE4(TXButton));
  FThumb.FNoScreenRect := True;
  FIncButton := TXButton(Sub_004C9EE4(TXButton));
  FIncButton.FNoScreenRect := True;
  FDecButton := TXButton(Sub_004C9EE4(TXButton));
  FDecButton.FNoScreenRect := True;
end;

{ 0x5A833C }
destructor TXGuiScroll.Destroy;
begin
  inherited Destroy;
end;

{ 0x5A8364 }
procedure TXGuiScroll.Sub_00890850(const progressTime: TProgressTimes);
var
  R: Extended;
begin
  if FHorizontal then
  begin
    if FLogicWidth > 0 then
    begin
      R := Sub_005A8C14;
      Sub_005A8C70(R + Ext(FScrollSpeed) * progressTime.deltaTime / FLogicWidth);
    end;
  end
  else if FLogicHeight > 0 then
  begin
    R := Sub_005A8C14;
    Sub_005A8C70(R + Ext(FScrollSpeed) * progressTime.deltaTime / FLogicHeight);
  end;
  inherited Sub_00890850(progressTime);
end;

{ 0x5A83E4 }
procedure TXGuiScroll.Sub_004CBF58(var rci: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  L, D: Integer;
begin
  inherited Sub_004CBF58(rci, RenderSelf, RenderChildren);
  if FNoScreenRect then Exit;
  if FHorizontal then
  begin
    L := FLogicWidth;
    if L > 0 then
    begin
      D := L - FIncButton.FLogicWidth - FDecButton.FLogicWidth - FThumb.FLogicWidth + FIncButton.FPositionX
        - FDecButton.FPositionX;
      FThumb.FPositionX := Round(Ext(D) * FPosition / Ext(L))
        + (FDecButton.FPositionX + FDecButton.FLogicWidth);
      FDecButton.FNoScreenRect := False;
      FIncButton.FNoScreenRect := False;
      FThumb.FNoScreenRect := False;
      FDecButton.Sub_004CBF58(rci, True, RenderChildren);
      FIncButton.Sub_004CBF58(rci, True, RenderChildren);
      FThumb.Sub_004CBF58(rci, True, RenderChildren);
      FDecButton.FNoScreenRect := True;
      FIncButton.FNoScreenRect := True;
      FThumb.FNoScreenRect := True;
    end;
  end
  else
  begin
    L := FLogicHeight;
    if L > 0 then
    begin
      D := L - FIncButton.FLogicHeight - FDecButton.FLogicHeight - FThumb.FLogicHeight + FIncButton.FPositionY
        - FDecButton.FPositionY;
      FThumb.FPositionY := Round(Ext(D) * FPosition / Ext(L))
        + (FDecButton.FPositionY + FDecButton.FLogicHeight);
      FDecButton.FNoScreenRect := False;
      FIncButton.FNoScreenRect := False;
      FThumb.FNoScreenRect := False;
      FDecButton.Sub_004CBF58(rci, True, RenderChildren);
      FIncButton.Sub_004CBF58(rci, True, RenderChildren);
      FThumb.Sub_004CBF58(rci, True, RenderChildren);
      FDecButton.FNoScreenRect := True;
      FIncButton.FNoScreenRect := True;
      FThumb.FNoScreenRect := True;
    end;
  end;
end;

{ 0x5A8664 }
procedure TXGuiScroll.Sub_005A8664(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState; X, Y: Integer);
var
  P: TPoint;
begin
  if FHorizontal then
  begin
    if Sender = FThumb then
    begin
      P := Mouse.CursorPos;
      FDragCursor := P.X;
      FDragPosition := FPosition;
    end;
  end
  else if Sender = FThumb then
  begin
    P := Mouse.CursorPos;
    FDragCursor := P.Y;
    FDragPosition := FPosition;
  end;
end;

{ 0x5A86D8 }
procedure TXGuiScroll.Sub_005A86D8(Sender: TObject);
begin
  if FHorizontal then
  begin
    if Sender = FDecButton then
    begin
      FPosition := FPosition - FStep;
      if FPosition < 0.0 then
        FPosition := 0.0;
    end
    else if Sender = FIncButton then
    begin
      FPosition := FStep + FPosition;
      if FLogicWidth < FPosition then
        FPosition := FLogicWidth;
    end;
  end
  else
  begin
    if Sender = FDecButton then
    begin
      FPosition := FPosition - FStep;
      if FPosition < 0.0 then
        FPosition := 0.0;
    end
    else if Sender = FIncButton then
    begin
      FPosition := FStep + FPosition;
      if FLogicHeight < FPosition then
        FPosition := FLogicHeight;
    end;
  end;
  if Assigned(FOnChange) then
    FOnChange(Self);
  Sub_00867DA4(Self, 11);
end;

{ 0x5A87F8 }
procedure TXGuiScroll.Sub_005A87F8(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  P: TPoint;
  N: Integer;
  E: Extended;
begin
  if not ((ssLeft in Shift) and (Sender = FThumb)) then Exit;
  if FHorizontal then
  begin
    if FLogicWidth > 0 then
    begin
      P := Mouse.CursorPos;
      N := (P.X - FDragCursor) * FLogicWidth;
      E := Ext(FLogicWidth) * FAbsoluteScaleX - FIncButton.FLogicWidth - FDecButton.FLogicWidth
        - FThumb.FLogicWidth + FIncButton.FPositionX - FDecButton.FPositionX;
      FPosition := Ext(N) / E + FDragPosition;
    end
    else
      FPosition := 0;
    if FPosition < 0.0 then
      FPosition := 0;
    if FLogicWidth < FPosition then
      FPosition := FLogicWidth;
  end
  else
  begin
    if FLogicHeight > 0 then
    begin
      P := Mouse.CursorPos;
      N := (P.Y - FDragCursor) * FLogicHeight;
      E := Ext(FLogicHeight) * FAbsoluteScaleY - FIncButton.FLogicHeight - FDecButton.FLogicHeight
        - FThumb.FLogicHeight + FIncButton.FPositionY - FDecButton.FPositionY;
      FPosition := Ext(N) / E + FDragPosition;
    end
    else
      FPosition := 0;
    if FPosition < 0.0 then
      FPosition := 0;
    if FLogicHeight < FPosition then
      FPosition := FLogicHeight;
  end;
  if Assigned(FOnChange) then
    FOnChange(Self);
  Sub_00867DA4(Self, 11);
end;

{ the three button setters 0x5A8A1C / 0x5A8AC4 / 0x5A8B6C: copy the source button, attach the handlers and, with
  AutoAlign, align the button (byte values: HAlign 7/4, VAlign 7/4 as in the binary) }

procedure AttachButton(Self: TXGuiScroll; B, Source: TXButton);
begin
  B.Assign(Source);
  B.FOnButtonClick := Self.Sub_005A86D8;
  B.FOnMouseDown := Self.Sub_005A8664;
  B.FOnMouseMove := Self.Sub_005A87F8;
  B.FAllowScroll := False;
end;

{ 0x5A8A1C }
procedure TXGuiScroll.Sub_005A8A1C(Source: TXButton; AutoAlign: Boolean);
var
  B: TXButton;
begin
  if Source = nil then Exit;
  B := FIncButton;
  AttachButton(Self, B, Source);
  if AutoAlign then
  begin
    { both orientations: right/bottom of the parent }
    B.FHAlign := TOSWHAlign(7);
    B.FVAlign := TOSWVAlign(7);
    B.FPositionX := 0;
    B.FPositionY := 0;
  end;
end;

{ 0x5A8AC4 }
procedure TXGuiScroll.Sub_005A8AC4(Source: TXButton; AutoAlign: Boolean);
var
  B: TXButton;
begin
  if Source = nil then Exit;
  B := FThumb;
  AttachButton(Self, B, Source);
  if AutoAlign then
    if FHorizontal then
    begin
      B.FHAlign := TOSWHAlign(4);
      B.FVAlign := TOSWVAlign(7);
      B.FPositionX := 0;
      B.FPositionY := 0;
    end
    else
    begin
      B.FHAlign := TOSWHAlign(7);
      B.FVAlign := TOSWVAlign(4);
      B.FPositionX := 0;
      B.FPositionY := 0;
    end;
end;

{ 0x5A8B6C }
procedure TXGuiScroll.Sub_005A8B6C(Source: TXButton; AutoAlign: Boolean);
var
  B: TXButton;
begin
  if Source = nil then Exit;
  B := FDecButton;
  AttachButton(Self, B, Source);
  if AutoAlign then
    if FHorizontal then
    begin
      B.FHAlign := TOSWHAlign(4);
      B.FVAlign := TOSWVAlign(7);
      B.FPositionX := 0;
      B.FPositionY := 0;
    end
    else
    begin
      B.FHAlign := TOSWHAlign(7);
      B.FVAlign := TOSWVAlign(4);
      B.FPositionX := 0;
      B.FPositionY := 0;
    end;
end;

{ 0x5A8C14 }
function TXGuiScroll.Sub_005A8C14: Single;
begin
  if FHorizontal then
  begin
    if FLogicWidth > 0 then
      Result := FPosition / Ext(FLogicWidth)
    else
      Result := 0;
  end
  else
  begin
    if FLogicHeight > 0 then
      Result := FPosition / Ext(FLogicHeight)
    else
      Result := 0;
  end;
end;

{ 0x5A8C70 }
procedure TXGuiScroll.Sub_005A8C70(Value: Single);
begin
  if FHorizontal then
  begin
    FPosition := Ext(FLogicWidth) * Value;
    if FPosition < 0.0 then
      FPosition := 0
    else if FLogicWidth < FPosition then
      FPosition := FLogicWidth;
  end
  else
  begin
    FPosition := Ext(FLogicHeight) * Value;
    if FPosition < 0.0 then
      FPosition := 0
    else if FLogicHeight < FPosition then
      FPosition := FLogicHeight;
  end;
end;

{ 0x5A8D1C }
procedure TXGuiScroll.Sub_0086C830(Value: TOSWMaterialLibrary);
begin
  inherited Sub_0086C830(Value);
  FThumb.Sub_0086C830(Value);
  FIncButton.Sub_0086C830(Value);
  FDecButton.Sub_0086C830(Value);
end;

{ TXGuiHScroll }

{ 0x5A8D60 }
constructor TXGuiHScroll.Create(AOwner: TComponent);
begin
  FHorizontal := True;
  inherited Create(AOwner);
end;

{ TXGuiVScroll }

{ 0x5A8D9C }
constructor TXGuiVScroll.Create(AOwner: TComponent);
begin
  FHorizontal := False;
  inherited Create(AOwner);
end;

initialization
  { 0x5A8E08 }
  Sub_00867F3C(TXGuiHScroll);
  Sub_00867F3C(TXGuiVScroll);
end.
