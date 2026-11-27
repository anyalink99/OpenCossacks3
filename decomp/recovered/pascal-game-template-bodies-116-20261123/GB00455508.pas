//SYM TListItems.AddItem
unit GB00455508;
interface
type
  TLVItem = packed record
    mask: LongWord; iItem: Integer; iSubItem: Integer; state: LongWord; stateMask: LongWord;
    pszText: PChar; cchTextMax: Integer; iImage: Integer; lParam: Longint; iIndent: Integer;
  end;
  TListItem = class(TObject)
  end;
  TCustomListView = class(TObject)
    procedure V0; virtual; abstract;
    procedure V1; virtual; abstract;
    procedure V2; virtual; abstract;
    procedure V3; virtual; abstract;
    procedure V4; virtual; abstract;
    procedure V5; virtual; abstract;
    procedure V6; virtual; abstract;
    procedure V7; virtual; abstract;
    procedure V8; virtual; abstract;
    procedure V9; virtual; abstract;
    procedure V10; virtual; abstract;
    procedure V11; virtual; abstract;
    procedure V12; virtual; abstract;
    procedure V13; virtual; abstract;
    procedure V14; virtual; abstract;
    procedure V15; virtual; abstract;
    procedure V16; virtual; abstract;
    procedure V17; virtual; abstract;
    procedure V18; virtual; abstract;
    procedure V19; virtual; abstract;
    procedure V20; virtual; abstract;
    procedure V21; virtual; abstract;
    procedure V22; virtual; abstract;
    procedure V23; virtual; abstract;
    procedure V24; virtual; abstract;
    procedure V25; virtual; abstract;
    procedure V26; virtual; abstract;
    procedure V27; virtual; abstract;
    procedure V28; virtual; abstract;
    procedure V29; virtual; abstract;
    procedure V30; virtual; abstract;
    procedure V31; virtual; abstract;
    procedure V32; virtual; abstract;
    procedure V33; virtual; abstract;
    procedure V34; virtual; abstract;
    procedure V35; virtual; abstract;
    procedure V36; virtual; abstract;
    procedure V37; virtual; abstract;
    procedure V38; virtual; abstract;
    procedure V39; virtual; abstract;
    procedure V40; virtual; abstract;
    procedure V41; virtual; abstract;
    procedure V42; virtual; abstract;
    procedure V43; virtual; abstract;
    procedure V44; virtual; abstract;
    procedure V45; virtual; abstract;
    procedure V46; virtual; abstract;
    procedure V47; virtual; abstract;
    procedure V48; virtual; abstract;
    procedure V49; virtual; abstract;
    procedure V50; virtual; abstract;
    procedure V51; virtual; abstract;
    procedure V52; virtual; abstract;
    procedure V53; virtual; abstract;
    procedure V54; virtual; abstract;
    procedure V55; virtual; abstract;
    procedure V56; virtual; abstract;
    procedure V57; virtual; abstract;
    procedure V58; virtual; abstract;
    procedure V59; virtual; abstract;
    procedure V60; virtual; abstract;
    procedure V61; virtual; abstract;
    function CreateListItem: TListItem; virtual;
  end;
  TListItems = class(TObject)
    FOwner: TCustomListView;
    function dep_00455558: Integer;
    function dep_0045557C: LongWord;
    function dep_00455E78(Index: Integer; ListItem: TListItem): TLVItem;
    function AddItem(Item: TListItem; Index: Integer): TListItem;
  end;
function dep_0043AB9C(hWnd: LongWord; const pItem: TLVItem): Integer;
implementation
function TCustomListView.CreateListItem: TListItem; begin Result := nil; end;
function TListItems.dep_00455558: Integer; begin Result := 0; end;
function TListItems.dep_0045557C: LongWord; begin Result := 0; end;
function TListItems.dep_00455E78(Index: Integer; ListItem: TListItem): TLVItem; begin end;
function dep_0043AB9C(hWnd: LongWord; const pItem: TLVItem): Integer; begin Result := 0; end;
function TListItems.AddItem(Item: TListItem; Index: Integer): TListItem;
begin
  if Item = nil then
    Result := FOwner.CreateListItem
  else
    Result := Item;
  Result := Result; Result := Result; Result := Result;
  if Index < 0 then
    Index := dep_00455558;
  dep_0043AB9C(dep_0045557C, dep_00455E78(Index, Result));
end;
end.
