unit GB005A9B84_P12;
//VA 005A9B84
//SYM TXGuiLayer.GetScrollPosition
//BIND GB005A9B84_P12.TOSWGuiControl.GetScrollPosition=00868674
//NOTE hand-written Pascal: XGuiLayer scroll position of a layer whose content is larger than its view: per alignment kind the offset from the scroll bar position scaled by the content overflow (rounded), otherwise the inherited OSWGui position

interface

type
  TXGuiScroll = class(TObject)
  public
    function dep_005A8C14: Single;
  end;

  TXGuiFrame = class(TObject)
  private
    FFields04: array[$04..$1F] of Byte;
    FOrigin: Single;
  end;

  TOSWGuiControl = class(TObject)
  private
    FFields04: array[$04..$43] of Byte;
    FFrame: TXGuiFrame;
    FFields48: array[$48..$A3] of Byte;
    FContentSize: Integer;
    FFieldA8: Integer;
    FViewSize: Integer;
    FFieldsB0: array[$B0..$F7] of Byte;
    FScale: Single;
  public
    function GetScrollPosition(Kind: Byte; Visible: Boolean): Integer;
  end;

  TXGuiLayer = class(TOSWGuiControl)
  private
    FFieldsFC: array[$FC..$277] of Byte;
    FScrollable: Boolean;
    function dep_005A9D8C: TXGuiScroll;
  public
    function GetScrollPosition(Kind: Byte; Visible: Boolean): Integer;
  end;

implementation

function TXGuiScroll.dep_005A8C14: Single;
begin
  Result := 0;
end;

function TOSWGuiControl.GetScrollPosition(Kind: Byte; Visible: Boolean): Integer;
begin
  Result := 0;
end;

function TXGuiLayer.dep_005A9D8C: TXGuiScroll;
begin
  Result := nil;
end;

function TXGuiLayer.GetScrollPosition(Kind: Byte; Visible: Boolean): Integer;
begin
  if (FContentSize > FViewSize) and Visible and FScrollable then
  begin
    Result := 0;
    case Kind of
      0..3:
        inherited GetScrollPosition(Kind, Visible);
      4:
        Result := Round(FFrame.FOrigin - dep_005A9D8C.dep_005A8C14 * (FContentSize - FViewSize) * FScale);
      6:
        Result := Round(FContentSize div 2 * FScale + FFrame.FOrigin
          - dep_005A9D8C.dep_005A8C14 * (FContentSize - FViewSize) * FScale);
      5:
        Result := Round(FContentSize * FScale + FFrame.FOrigin
          - dep_005A9D8C.dep_005A8C14 * (FContentSize - FViewSize) * FScale);
      7:
        Result := Round(FContentSize * FScale + FFrame.FOrigin
          - dep_005A9D8C.dep_005A8C14 * (FContentSize - FViewSize) * FScale);
    end;
  end
  else
    Result := inherited GetScrollPosition(Kind, Visible);
end;

end.
