unit AssetRead83;
{$C-}{$R-}{$Q-}{$B-}
interface
type
 TAssetNodeView=class(TObject)
  function Find(const Name:AnsiString):TAssetNodeView;
  function Count:Integer;
  function Item(Index:Integer):TAssetNodeView;
  function AsInteger:Integer;
  function AsSingle:Single;
  function ReadInteger(const Name:AnsiString;Default:Integer):Integer;
  function ReadSingle(const Name:AnsiString;Default:Single):Single;
  function ReadText(const Name:AnsiString;const Default:AnsiString):AnsiString;
  function ReadBoolean(const Name:AnsiString;Default:Boolean):Boolean;
 end;
 TAssetIntegerListView=class(TObject)
  procedure Clear;
  function Add(Value:Integer):Integer;
 end;
 TAssetSingleListView=class(TObject)
  procedure Clear;
  function Add(Value:Single):Integer;
 end;
implementation
uses SysUtils;
function TAssetNodeView.ReadText(const Name:AnsiString;const Default:AnsiString):AnsiString;begin raise Exception.Create('Retained native boundary');end;
function TAssetNodeView.ReadBoolean(const Name:AnsiString;Default:Boolean):Boolean;begin raise Exception.Create('Retained native boundary');end;
function TAssetNodeView.Find(const Name:AnsiString):TAssetNodeView;begin raise Exception.Create('Retained native boundary');end;
function TAssetNodeView.Count:Integer;begin raise Exception.Create('Retained native boundary');end;
function TAssetNodeView.Item(Index:Integer):TAssetNodeView;begin raise Exception.Create('Retained native boundary');end;
function TAssetNodeView.AsInteger:Integer;begin raise Exception.Create('Retained native boundary');end;
function TAssetNodeView.AsSingle:Single;begin raise Exception.Create('Retained native boundary');end;
function TAssetNodeView.ReadInteger(const Name:AnsiString;Default:Integer):Integer;begin raise Exception.Create('Retained native boundary');end;
function TAssetNodeView.ReadSingle(const Name:AnsiString;Default:Single):Single;begin raise Exception.Create('Retained native boundary');end;
procedure TAssetIntegerListView.Clear;begin raise Exception.Create('Retained native boundary');end;
function TAssetIntegerListView.Add(Value:Integer):Integer;begin raise Exception.Create('Retained native boundary');end;
procedure TAssetSingleListView.Clear;begin raise Exception.Create('Retained native boundary');end;
function TAssetSingleListView.Add(Value:Single):Integer;begin raise Exception.Create('Retained native boundary');end;
end.
