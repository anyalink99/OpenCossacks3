unit frmReplaceUnits;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject;

type
  TReplaceUnitsDlg = class(TForm)
    LabelOldUnitType: TLabel;
    LabelNewUnitType: TLabel;
    ButtonOK: TButton;
    ButtonCancel: TButton;
    EditRaceNameOld: TEdit;
    LabelRaceNameOld: TLabel;
    LabelPlayerNameOld: TLabel;
    EditPlayerNameOld: TEdit;
    LabelBaseNameOld: TLabel;
    EditBaseNameOld: TEdit;
    LabelRaceNameNew: TLabel;
    EditRaceNameNew: TEdit;
    LabelBaseNameNew: TLabel;
    EditBaseNameNew: TEdit;
    LabelCustomNameOld: TLabel;
    EditCustomNameOld: TEdit;
    CheckBoxStoreDirUp: TCheckBox;
    CheckBoxStoreScale: TCheckBox;
    procedure ButtonOKClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
  private
    FProject: TXProject;
  public
    property Project: TXProject read FProject write FProject;
  end;

var
  vReplaceUnitsDlg: TReplaceUnitsDlg;

function FormReplaceUnitsDlg: TReplaceUnitsDlg;
procedure ReleaseReplaceUnitsDlg;

implementation

uses
  XPlayer, XRace, XObjectCollection, XGameObject, OSWVectorTypes;

{$R *.dfm}

procedure ReleaseReplaceUnitsDlg;
begin
  if Assigned(vReplaceUnitsDlg) then
  begin
    vReplaceUnitsDlg.Free;
    vReplaceUnitsDlg := nil;
  end;
end;

function FormReplaceUnitsDlg: TReplaceUnitsDlg;
begin
  if not Assigned(vReplaceUnitsDlg) then
    vReplaceUnitsDlg := TReplaceUnitsDlg.Create(nil);
  Result := vReplaceUnitsDlg;
end;

procedure TReplaceUnitsDlg.ButtonOKClick(Sender: TObject);
var
  I, J: Integer;
  Player: TXPlayer;
  RaceNameOld, PlayerNameOld, BaseNameOld, CustomNameOld: string;
  RaceNameNew, BaseNameNew: string;
  Race: TXRace;
  ObjectCollection: TXObjectCollection;
  ObjectItem: TXObjectItem;
  GameObject: TXGameObject;
  Position, Up, Direction, Scale: TAffineVector;
begin
  if Assigned(FProject) then
  begin
    RaceNameOld := EditRaceNameOld.Text;
    PlayerNameOld := EditPlayerNameOld.Text;
    BaseNameOld := EditBaseNameOld.Text;
    CustomNameOld := EditCustomNameOld.Text;
    if (RaceNameOld = '') and (PlayerNameOld = '') and (BaseNameOld = '') and (CustomNameOld = '') then
    begin
      ShowMessage('filter options is empty');
      Exit;
    end;

    RaceNameNew := EditRaceNameNew.Text;
    BaseNameNew := EditBaseNameNew.Text;
    if RaceNameNew = '' then
    begin
      ShowMessage('racename is empty');
      Exit;
    end;
    if BaseNameNew = '' then
    begin
      ShowMessage('basename is empty');
      Exit;
    end;

    Race := FProject.Races.RaceByName[RaceNameNew];
    if Assigned(Race) then
      ObjectCollection := Race.ObjectCollection
    else
    begin
      ShowMessage('did not found race with name ' + RaceNameNew);
      Exit;
    end;
    if Assigned(ObjectCollection) then
      ObjectItem := ObjectCollection.FindObjectItemBaseName(BaseNameNew)
    else
      ObjectItem := nil;
    if not Assigned(ObjectItem) then
    begin
      ShowMessage('did not found gameobject with basename ' + BaseNameNew);
      Exit;
    end;

    for I := FProject.Players.Count - 1 downto 0 do
    begin
      Player := FProject.Players.Player[I];
      if (PlayerNameOld = '') or not SameText(Player.Name, PlayerNameOld) then
        Continue;
      for J := Player.CountOfGameObject - 1 downto 0 do
      begin
        GameObject := Player.GameObject[J];
        if (RaceNameOld <> '') and not SameText(GameObject.RaceName, RaceNameOld) then
          Continue;
        if (BaseNameOld <> '') and not SameText(GameObject.BaseName, BaseNameOld) then
          Continue;
        if (CustomNameOld <> '') and not SameText(GameObject.CustomName, CustomNameOld) then
          Continue;
        Position := GameObject.Position.AsAffineVector;
        Up := GameObject.Up.AsAffineVector;
        Direction := GameObject.Direction.AsAffineVector;
        Scale := GameObject.Scale.AsAffineVector;
        GameObject.Destroy;
        GameObject := Player.AddNewGameObject(RaceNameNew, BaseNameNew, Position);
        if CheckBoxStoreDirUp.Checked then
        begin
          GameObject.Direction.AsAffineVector := Direction;
          GameObject.Up.AsAffineVector := Up;
        end;
        if CheckBoxStoreScale.Checked then
          GameObject.Scale.AsAffineVector := Scale;
      end;
    end;
  end;
  Hide;
end;

procedure TReplaceUnitsDlg.ButtonCancelClick(Sender: TObject);
begin
  Hide;
end;

initialization

finalization
  ReleaseReplaceUnitsDlg;

end.
