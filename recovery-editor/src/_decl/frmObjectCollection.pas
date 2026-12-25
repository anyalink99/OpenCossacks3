unit frmObjectCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, Grids, ExtCtrls, Buttons,
  XObjectCollection;

type
  TFormObjectCollection = class(TForm)
    MainMenuObjectCollcetion: TMainMenu;
    OpenDialogObjectCollection: TOpenDialog;
    SaveDialogObjectCollection: TSaveDialog;
    ObjectCollcetionFile: TMenuItem;
    ObjectCollcetionOpen: TMenuItem;
    ObjectCollcetionSaveAs: TMenuItem;
    StringGridObjectCollection: TStringGrid;
    PanelTop: TPanel;
    SpeedButtonObjectCollectionItemAdd: TSpeedButton;
    SpeedButtonObjectCollectionItemRemove: TSpeedButton;
    SpeedButtonObjectCollectionItemEditProperties: TSpeedButton;
    SpeedButtonObjectCollectionItemEditLodActor: TSpeedButton;
    ObjectCollcetionSearch: TMenuItem;
    ObjectCollcetionSearchRaceName: TMenuItem;
    ObjectCollcetionSearchBaseName: TMenuItem;
    procedure ObjectCollcetionOpenClick(Sender: TObject);
    procedure ObjectCollcetionSaveAsClick(Sender: TObject);
    procedure SpeedButtonObjectCollectionItemAddClick(Sender: TObject);
    procedure SpeedButtonObjectCollectionItemRemoveClick(Sender: TObject);
    procedure SpeedButtonObjectCollectionItemEditPropertiesClick(Sender: TObject);
    procedure StringGridObjectCollectionClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure SpeedButtonObjectCollectionItemEditLodActorClick(Sender: TObject);
    procedure ObjectCollcetionSearchRaceNameClick(Sender: TObject);
    procedure ObjectCollcetionSearchBaseNameClick(Sender: TObject);
  private
    FFileName: string;
    FChanged: Boolean;
    FClassObjectCollection: TXObjectCollection;
    procedure SaveAs;
    procedure Save;
    procedure ItemEnabled;
    procedure ItemDisable;
    procedure SetClassObjectCollection(Value: TXObjectCollection);
    procedure RefreshObjectCollectionList;
    procedure ClearObjectCollectionList;
  published
    property ClassObjectCollection: TXObjectCollection read FClassObjectCollection write SetClassObjectCollection;
    property FileName: string read FFileName write FFileName;
  end;

function FormObjectCollection: TFormObjectCollection;
procedure ReleaseFormObjectCollection;

implementation

procedure TFormObjectCollection.ObjectCollcetionOpenClick(Sender: TObject); {@006DEDCC}
begin
end;

procedure TFormObjectCollection.ObjectCollcetionSaveAsClick(Sender: TObject); {@006DEEF8}
begin
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemAddClick(Sender: TObject); {@006DEF00}
begin
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemRemoveClick(Sender: TObject); {@006DEF58}
begin
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemEditPropertiesClick(Sender: TObject); {@006DEFF0}
begin
end;

procedure TFormObjectCollection.StringGridObjectCollectionClick(Sender: TObject); {@006DF070}
begin
end;

procedure TFormObjectCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@006DF09C}
begin
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemEditLodActorClick(Sender: TObject); {@006DF10C}
begin
end;

procedure TFormObjectCollection.ObjectCollcetionSearchRaceNameClick(Sender: TObject); {@006DF1C4}
begin
end;

procedure TFormObjectCollection.ObjectCollcetionSearchBaseNameClick(Sender: TObject); {@006DF2C4}
begin
end;

procedure TFormObjectCollection.SaveAs; {@006DE9B4}
begin
end;

procedure TFormObjectCollection.Save; {@006DEAE0}
begin
end;

procedure TFormObjectCollection.ItemEnabled; {@006DEB10}
begin
end;

procedure TFormObjectCollection.ItemDisable; {@006DEB3C}
begin
end;

procedure TFormObjectCollection.SetClassObjectCollection(Value: TXObjectCollection); {@006DEB68}
begin
end;

procedure TFormObjectCollection.RefreshObjectCollectionList; {@006DEC60}
begin
end;

procedure TFormObjectCollection.ClearObjectCollectionList; {@006DED74}
begin
end;

function FormObjectCollection: TFormObjectCollection; {@006DE974}
begin
end;

procedure ReleaseFormObjectCollection; {@006DE998}
begin
end;

end.
