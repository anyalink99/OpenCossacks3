unit SynGutterMarkViews;

interface

uses Classes;

type
  { Borrowed views of native marks and mark lists. The editor owns
    allocation, changes to the mark list, and destruction. }
  TSynGutterMarkView = class
  private
    FLine, FChar, FImage: Integer;
    FEditor: Pointer;
    FVisible, FInternalImage: Boolean;
    FBookmarkNum: Integer;
    function GetIsBookmark: Boolean;
  public
    property Line: Integer read FLine;
    property ImageIndex: Integer read FImage;
    property Visible: Boolean read FVisible;
    property InternalImage: Boolean read FInternalImage;
    property IsBookmark: Boolean read GetIsBookmark;
  end;

  TSynGutterMarkListView = class(TList)
  private
    FEditor: Pointer;
    FOnChange: TNotifyEvent;
    function Get(Index: Integer): TSynGutterMarkView;
  public
    property Items[Index: Integer]: TSynGutterMarkView read Get; default;
  end;

implementation

function TSynGutterMarkView.GetIsBookmark: Boolean;
begin
  Result := (FBookmarkNum >= 0);
end;

function TSynGutterMarkListView.Get(Index: Integer): TSynGutterMarkView;
begin
  Result := TSynGutterMarkView(inherited Get(Index));
end;

end.
