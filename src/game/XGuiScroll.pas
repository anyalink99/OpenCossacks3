unit XGuiScroll;

interface

uses Classes, Controls, OSWGui, OSWTexture, OSWState, OSWMisc, XButton;

type
  TXGuiScroll = class(TOSWImageGuiControl) // @size $298
  public
    FThumb: TXButton; // @offset $268
    FEndButton: TXButton; // @offset $26C
    FStartButton: TXButton; // @offset $270
    FBarOffset: Single; // @offset $274
    FStep: Integer; // @offset $278
    FDragCursor: Integer; // @offset $27C
    FDragOffset: Single; // @offset $280
    FOnChange: TNotifyEvent; // @offset $288
    FHorizontal: Boolean; // @offset $290
    FBarAutoScrollSpeed: Single; // @offset $294
    function GetScrollPosition: Single; // @addr $5A8C14
    procedure SetScrollPosition(Position: Single); // @addr $5A8C70
    constructor Create(AOwner: TComponent); override; // @addr $5A82A0 @slot $2C
    destructor Destroy; override; // @addr $5A833C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5A83E4 @slot $98
    procedure OnScrollMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $5A8664
    procedure OnScrollClick(Sender: TObject); // @addr $5A86D8
    procedure OnScrollMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $5A87F8
    procedure SetScrollDownSource(Button: TXButton; ResetPosition: Boolean); // @addr $5A8A1C
    procedure SetScrollerSource(Button: TXButton; ResetPosition: Boolean); // @addr $5A8AC4
    procedure SetScrollUpSource(Button: TXButton; ResetPosition: Boolean); // @addr $5A8B6C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5A8364 @slot $30
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); override; // @addr $5A8D1C @slot $168
  end;

  TXGuiHScroll = class(TXGuiScroll) // @size $298
  public
    constructor Create(AOwner: TComponent); override; // @addr $5A8D60 @slot $2C
  end;

  TXGuiVScroll = class(TXGuiScroll) // @size $298
  public
    constructor Create(AOwner: TComponent); override; // @addr $5A8D9C @slot $2C
  end;

implementation


{ @routine $5A82A0 TXGuiScroll_Create }
constructor TXGuiScroll.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FStep := 10;
  FThumb := TXButton(AddNewChild(TXButton));
  FThumb.FRenderDisabled := True;
  FEndButton := TXButton(AddNewChild(TXButton));
  FEndButton.FRenderDisabled := True;
  FStartButton := TXButton(AddNewChild(TXButton));
  FStartButton.FRenderDisabled := True;
end;
{ @end $5A82A0 }

{ @routine $5A833C TXGuiScroll_Destroy }
destructor TXGuiScroll.Destroy;
begin
  inherited Destroy;
end;
{ @end $5A833C }

{ @routine $5A8364 TXGuiScroll_DoProgress }
procedure TXGuiScroll.DoProgress(const Times: TProgressTimes);
begin
  if FHorizontal then
  begin
    if FLogicWidth > 0 then
      SetScrollPosition(GetScrollPosition + FBarAutoScrollSpeed * Times.DeltaTime / FLogicWidth);
  end
  else if FLogicHeight > 0 then
    SetScrollPosition(GetScrollPosition + FBarAutoScrollSpeed * Times.DeltaTime / FLogicHeight);
  inherited DoProgress(Times);
end;
{ @end $5A8364 }

{ @routine $5A83E4 TXGuiScroll_DoRender }
procedure TXGuiScroll.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  inherited DoRender(RCI, RenderSelf, RenderChildren);
  if not FRenderDisabled then
  begin
    if FHorizontal then
    begin
      if FLogicWidth > 0 then
      begin
        FThumb.FPositionX := (FStartButton.FPositionX + FStartButton.FLogicWidth) +
          Round((FLogicWidth - FEndButton.FLogicWidth -
          FStartButton.FLogicWidth - FThumb.FLogicWidth + FEndButton.FPositionX -
          FStartButton.FPositionX) * FBarOffset / FLogicWidth);
        FStartButton.FRenderDisabled := False;
        FEndButton.FRenderDisabled := False;
        FThumb.FRenderDisabled := False;
        FStartButton.DoRender(RCI, True, RenderChildren);
        FEndButton.DoRender(RCI, True, RenderChildren);
        FThumb.DoRender(RCI, True, RenderChildren);
        FStartButton.FRenderDisabled := True;
        FEndButton.FRenderDisabled := True;
        FThumb.FRenderDisabled := True;
      end;
    end
    else if FLogicHeight > 0 then
    begin
      FThumb.FPositionY := (FStartButton.FPositionY + FStartButton.FLogicHeight) +
        Round((FLogicHeight - FEndButton.FLogicHeight -
        FStartButton.FLogicHeight - FThumb.FLogicHeight + FEndButton.FPositionY -
        FStartButton.FPositionY) * FBarOffset / FLogicHeight);
      FStartButton.FRenderDisabled := False;
      FEndButton.FRenderDisabled := False;
      FThumb.FRenderDisabled := False;
      FStartButton.DoRender(RCI, True, RenderChildren);
      FEndButton.DoRender(RCI, True, RenderChildren);
      FThumb.DoRender(RCI, True, RenderChildren);
      FStartButton.FRenderDisabled := True;
      FEndButton.FRenderDisabled := True;
      FThumb.FRenderDisabled := True;
    end;
  end;
end;
{ @end $5A83E4 }

{ @routine $5A8664 TXGuiScroll_OnScrollMouseDown }
procedure TXGuiScroll.OnScrollMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if FHorizontal then
  begin
    if Sender = FThumb then
    begin
      FDragCursor := Mouse.CursorPos.X;
      FDragOffset := FBarOffset;
    end;
  end
  else if Sender = FThumb then
  begin
    FDragCursor := Mouse.CursorPos.Y;
    FDragOffset := FBarOffset;
  end;
end;
{ @end $5A8664 }

{ @routine $5A86D8 TXGuiScroll_OnScrollClick }
procedure TXGuiScroll.OnScrollClick(Sender: TObject);
begin
  if FHorizontal then
  begin
    if Sender = FStartButton then
    begin
      FBarOffset := FBarOffset - FStep;
      if FBarOffset < 0 then FBarOffset := 0;
    end
    else if Sender = FEndButton then
    begin
      FBarOffset := FStep + FBarOffset;
      if FLogicWidth < FBarOffset then FBarOffset := FLogicWidth;
    end;
  end
  else if Sender = FStartButton then
  begin
    FBarOffset := FBarOffset - FStep;
    if FBarOffset < 0 then FBarOffset := 0;
  end
  else if Sender = FEndButton then
  begin
    FBarOffset := FStep + FBarOffset;
    if FLogicHeight < FBarOffset then FBarOffset := FLogicHeight;
  end;
  if Assigned(FOnChange) then FOnChange(Self);
  DoGuiHookEvent(Self, geScroll);
end;
{ @end $5A86D8 }

{ @routine $5A87F8 TXGuiScroll_OnScrollMouseMove }
procedure TXGuiScroll.OnScrollMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if (ssLeft in Shift) and (Sender = FThumb) then
  begin
    if FHorizontal then
    begin
      if FLogicWidth > 0 then
        FBarOffset := ((Mouse.CursorPos.X - FDragCursor) * FLogicWidth) /
          (FLogicWidth * FScreenScaleX - FEndButton.FLogicWidth -
          FStartButton.FLogicWidth - FThumb.FLogicWidth + FEndButton.FPositionX -
          FStartButton.FPositionX) + FDragOffset
      else
        FBarOffset := 0;
      if FBarOffset < 0 then FBarOffset := 0;
      if FLogicWidth < FBarOffset then FBarOffset := FLogicWidth;
      if Assigned(FOnChange) then FOnChange(Self);
      DoGuiHookEvent(Self, geScroll);
    end
    else
    begin
      if FLogicHeight > 0 then
        FBarOffset := ((Mouse.CursorPos.Y - FDragCursor) * FLogicHeight) /
          (FLogicHeight * FScreenScaleY - FEndButton.FLogicHeight -
          FStartButton.FLogicHeight - FThumb.FLogicHeight + FEndButton.FPositionY -
          FStartButton.FPositionY) + FDragOffset
      else
        FBarOffset := 0;
      if FBarOffset < 0 then FBarOffset := 0;
      if FLogicHeight < FBarOffset then FBarOffset := FLogicHeight;
      if Assigned(FOnChange) then FOnChange(Self);
      DoGuiHookEvent(Self, geScroll);
    end;
  end;
end;
{ @end $5A87F8 }

{ @routine $5A8A1C TXGuiScroll_SetScrollDownSource }
procedure TXGuiScroll.SetScrollDownSource(Button: TXButton; ResetPosition: Boolean);
var
  Target: TXButton;
begin
  if Assigned(Button) then
  begin
    Target := FEndButton;
    Target.Assign(Button);
    Target.FOnClick := OnScrollClick;
    Target.FOnMouseDown := OnScrollMouseDown;
    Target.FOnPointerMove := OnScrollMouseMove;
    Target.FAllowScroll := False;
    if ResetPosition then
    begin
      if FHorizontal then
      begin
        Target.FHorizontalAlignment := halParentRightWidth;
        Target.FVerticalAlignment := valParentBottomHeight;
        Target.FPositionX := 0;
        Target.FPositionY := 0;
      end
      else
      begin
        Target.FHorizontalAlignment := halParentRightWidth;
        Target.FVerticalAlignment := valParentBottomHeight;
        Target.FPositionX := 0;
        Target.FPositionY := 0;
      end;
    end;
  end;
end;
{ @end $5A8A1C }

{ @routine $5A8AC4 TXGuiScroll_SetScrollerSource }
procedure TXGuiScroll.SetScrollerSource(Button: TXButton; ResetPosition: Boolean);
var
  Target: TXButton;
begin
  if Assigned(Button) then
  begin
    Target := FThumb;
    Target.Assign(Button);
    Target.FOnClick := OnScrollClick;
    Target.FOnMouseDown := OnScrollMouseDown;
    Target.FOnPointerMove := OnScrollMouseMove;
    Target.FAllowScroll := False;
    if ResetPosition then
    begin
      if FHorizontal then
      begin
        Target.FHorizontalAlignment := halParentLeft;
        Target.FVerticalAlignment := valParentBottomHeight;
        Target.FPositionX := 0;
        Target.FPositionY := 0;
      end
      else
      begin
        Target.FHorizontalAlignment := halParentRightWidth;
        Target.FVerticalAlignment := valParentTop;
        Target.FPositionX := 0;
        Target.FPositionY := 0;
      end;
    end;
  end;
end;
{ @end $5A8AC4 }

{ @routine $5A8B6C TXGuiScroll_SetScrollUpSource }
procedure TXGuiScroll.SetScrollUpSource(Button: TXButton; ResetPosition: Boolean);
var
  Target: TXButton;
begin
  if Assigned(Button) then
  begin
    Target := FStartButton;
    Target.Assign(Button);
    Target.FOnClick := OnScrollClick;
    Target.FOnMouseDown := OnScrollMouseDown;
    Target.FOnPointerMove := OnScrollMouseMove;
    Target.FAllowScroll := False;
    if ResetPosition then
    begin
      if FHorizontal then
      begin
        Target.FHorizontalAlignment := halParentLeft;
        Target.FVerticalAlignment := valParentBottomHeight;
        Target.FPositionX := 0;
        Target.FPositionY := 0;
      end
      else
      begin
        Target.FHorizontalAlignment := halParentRightWidth;
        Target.FVerticalAlignment := valParentTop;
        Target.FPositionX := 0;
        Target.FPositionY := 0;
      end;
    end;
  end;
end;
{ @end $5A8B6C }

{ @routine $5A8C14 TXGuiScroll_GetScrollPosition }
function TXGuiScroll.GetScrollPosition: Single;
begin
  if FHorizontal then
  begin
    if FLogicWidth > 0 then
      Result := FBarOffset / FLogicWidth
    else
      Result := 0;
  end
  else
  begin
    if FLogicHeight > 0 then
      Result := FBarOffset / FLogicHeight
    else
      Result := 0;
  end;
end;
{ @end $5A8C14 }

{ @routine $5A8C70 TXGuiScroll_SetScrollPosition }
procedure TXGuiScroll.SetScrollPosition(Position: Single);
begin
  if FHorizontal then
  begin
    FBarOffset := FLogicWidth * Position;
    if FBarOffset < 0 then
      FBarOffset := 0
    else if FBarOffset > FLogicWidth then
      FBarOffset := FLogicWidth;
  end
  else
  begin
    FBarOffset := FLogicHeight * Position;
    if FBarOffset < 0 then
      FBarOffset := 0
    else if FBarOffset > FLogicHeight then
      FBarOffset := FLogicHeight;
  end;
end;
{ @end $5A8C70 }

{ @routine $5A8D1C TXGuiScroll_SetMaterialLibrary }
procedure TXGuiScroll.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  inherited SetMaterialLibrary(Value);
  FThumb.SetMaterialLibrary(Value);
  FEndButton.SetMaterialLibrary(Value);
  FStartButton.SetMaterialLibrary(Value);
end;
{ @end $5A8D1C }

{ @routine $5A8D60 TXGuiHScroll_Create }
constructor TXGuiHScroll.Create(AOwner: TComponent);
begin
  FHorizontal := True;
  inherited Create(AOwner);
end;
{ @end $5A8D60 }

{ @routine $5A8D9C TXGuiVScroll_Create }
constructor TXGuiVScroll.Create(AOwner: TComponent);
begin
  FHorizontal := False;
  inherited Create(AOwner);
end;
{ @end $5A8D9C }

// @unit-initialization $5A8E08
// @unit-finalization $5A8DD8
initialization
  RegisterGuiClass(TXGuiHScroll);
  RegisterGuiClass(TXGuiVScroll);

end.
