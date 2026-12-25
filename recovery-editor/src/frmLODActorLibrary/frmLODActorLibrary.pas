unit frmLODActorLibrary;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject,
  XLODActorLibrary;

type
  TFormLODActorLibrary = class(TForm)
    ListBoxLODActorLibrary: TListBox;
    LabelLODActorName: TLabel;
    EditLODActorName: TEdit;
    LabelLODActorFileName: TLabel;
    EditLODActorFileName: TEdit;
    LabelMaterialLibraryInterfaceName: TLabel;
    EditMaterialLibraryInterfaceName: TEdit;
    ButtonLODActor: TButton;
    ButtonMaterialLibraryInterface: TButton;
    CheckBoxLODActorLoaded: TCheckBox;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonReload: TButton;
    CheckBoxImpFBO: TCheckBox;
    CheckBoxImpPerpCorr: TCheckBox;
    CheckBoxImpMipMap: TCheckBox;
    CheckBoxImpMoreCoronas: TCheckBox;
    ButtonFullReload: TButton;
    CheckBoxImpRotated: TCheckBox;
    CheckBoxImpLocalLighting: TCheckBox;
    procedure EditLODActorNameChange(Sender: TObject);
    procedure EditLODActorFileNameChange(Sender: TObject);
    procedure EditMaterialLibraryInterfaceNameChange(Sender: TObject);
    procedure ButtonLODActorClick(Sender: TObject);
    procedure ButtonMaterialLibraryInterfaceClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ListBoxLODActorLibraryClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ButtonReloadClick(Sender: TObject);
    procedure CheckBoxImpFBOClick(Sender: TObject);
    procedure ButtonFullReloadClick(Sender: TObject);
    procedure CheckBoxImpMipMapClick(Sender: TObject);
    procedure CheckBoxImpPerpCorrClick(Sender: TObject);
    procedure CheckBoxImpMoreCoronasClick(Sender: TObject);
    procedure CheckBoxImpRotatedClick(Sender: TObject);
    procedure CheckBoxImpLocalLightingClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure SetProject(Value: TXProject);
    function GetSelected: TXLODActorLibItem;
    procedure RefreshListBox;
  published
    property Project: TXProject read FProject write SetProject;
    property Selected: TXLODActorLibItem read GetSelected;
  end;

var
  vFormLODActorLibrary: TFormLODActorLibrary;

function FormLODActorLibrary: TFormLODActorLibrary;
procedure ReleaseFormLODActorLibrary;

resourcestring
  SSaveChanges = 'Save changes to project ?';

implementation

uses
  formActorEdit, frmMaterialLibrary, XGameObject, XLODActor, OSWMisc, OSWImposter;

{$R *.dfm}

function FormLODActorLibrary: TFormLODActorLibrary;
begin
  if not Assigned(vFormLODActorLibrary) then
    vFormLODActorLibrary := TFormLODActorLibrary.Create(nil);
  Result := vFormLODActorLibrary;
end;

procedure ReleaseFormLODActorLibrary;
begin
  if Assigned(vFormLODActorLibrary) then
  begin
    vFormLODActorLibrary.Free;
    vFormLODActorLibrary := nil;
  end;
end;

procedure TFormLODActorLibrary.EditLODActorNameChange(Sender: TObject);
begin
  if Selected <> nil then
    Selected.LibActorName := EditLODActorName.Text;
end;

procedure TFormLODActorLibrary.EditLODActorFileNameChange(Sender: TObject);
begin
  if Selected <> nil then
    Selected.LODActorFileName := EditLODActorFileName.Text;
end;

procedure TFormLODActorLibrary.EditMaterialLibraryInterfaceNameChange(Sender: TObject);
begin
  if Selected <> nil then
    Selected.MaterialLibraryInterfaceName := EditMaterialLibraryInterfaceName.Text;
end;

procedure TFormLODActorLibrary.ButtonLODActorClick(Sender: TObject);
begin
  if (Selected <> nil) and (Selected.LODActor <> nil) then
  begin
    if not Selected.LODActorLoaded then
    begin
      Selected.LODActorLoaded := True;
      FormEditActor.ClassLODActor := Selected.LODActor;
      FormEditActor.ShowModal;
      FormEditActor.ClassLODActor := nil;
      Selected.LODActorLoaded := False;
    end
    else
    begin
      FormEditActor.ClassLODActor := Selected.LODActor;
      FormEditActor.ShowModal;
    end;
  end;
end;

procedure TFormLODActorLibrary.ButtonMaterialLibraryInterfaceClick(Sender: TObject);
begin
  if (Selected <> nil) and (Selected.MaterialLibraryInterface <> nil) then
  begin
    if not Selected.LODActorLoaded then
    begin
      Selected.LODActorLoaded := True;
      FormMaterialLibrary.ClassMaterialLibrary := Selected.MaterialLibraryInterface;
      FormMaterialLibrary.ShowModal;
      FormMaterialLibrary.ClassMaterialLibrary := nil;
      Selected.LODActorLoaded := False;
    end
    else
    begin
      FormMaterialLibrary.ClassMaterialLibrary := Selected.MaterialLibraryInterface;
      FormMaterialLibrary.ShowModal;
    end;
  end;
end;

procedure TFormLODActorLibrary.ButtonAddClick(Sender: TObject);
var
  S: string;
begin
  if Assigned(FProject) then
  begin
    S := 'LODActorName' + IntToStr(FProject.Resource.LODActorLibrary.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FProject.Resource.LODActorLibrary.Add.LibActorName := S;
      RefreshListBox;
    end;
  end;
end;

procedure TFormLODActorLibrary.ButtonRemoveClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    FProject.Resource.LODActorLibrary.Delete(Selected.Index);
    RefreshListBox;
    EditLODActorName.Text := '';
    EditLODActorName.Enabled := False;
    EditLODActorFileName.Text := '';
    EditLODActorFileName.Enabled := False;
    EditMaterialLibraryInterfaceName.Text := '';
    EditMaterialLibraryInterfaceName.Enabled := False;
    CheckBoxLODActorLoaded.Checked := False;
    ButtonLODActor.Enabled := False;
    ButtonMaterialLibraryInterface.Enabled := False;
    ButtonRemove.Enabled := False;
  end;
end;

procedure TFormLODActorLibrary.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FProject) and OpenDialog.Execute then
  begin
    FProject.Resource.LODActorLibrary.LoadFromFile(OpenDialog.FileName);
    Project := FProject;
  end;
end;

procedure TFormLODActorLibrary.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FProject) and SaveDialog.Execute then
    FProject.Resource.LODActorLibrary.SaveToFile(SaveDialog.FileName);
end;

procedure TFormLODActorLibrary.ListBoxLODActorLibraryClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    EditLODActorName.Text := Selected.LibActorName;
    EditLODActorFileName.Text := Selected.LODActorFileName;
    EditMaterialLibraryInterfaceName.Text := Selected.MaterialLibraryInterfaceName;
    CheckBoxLODActorLoaded.Checked := Selected.LODActorLoaded;
    ButtonRemove.Enabled := True;
    EditLODActorName.Enabled := True;
    EditLODActorFileName.Enabled := True;
    EditMaterialLibraryInterfaceName.Enabled := True;
    ButtonLODActor.Enabled := True;
    ButtonMaterialLibraryInterface.Enabled := True;
  end;
end;

procedure TFormLODActorLibrary.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(FProject) then
    case MessageDlg(SSaveChanges, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes:
        FProject.Resource.LODActorLibrary.SaveToFile(FProject.Resource.LODActorLibraryFileName);
      mrCancel:
        Action := caNone;
    end;
end;

procedure TFormLODActorLibrary.FormCreate(Sender: TObject);
begin
  Project := nil;
end;

procedure TFormLODActorLibrary.SetProject(Value: TXProject);
begin
  FProject := nil;
  ListBoxLODActorLibrary.Clear;
  EditLODActorName.Text := '';
  EditLODActorFileName.Text := '';
  EditMaterialLibraryInterfaceName.Text := '';
  CheckBoxLODActorLoaded.Checked := False;
  ListBoxLODActorLibrary.Enabled := False;
  EditLODActorName.Enabled := False;
  EditLODActorFileName.Enabled := False;
  EditMaterialLibraryInterfaceName.Enabled := False;
  CheckBoxLODActorLoaded.Enabled := False;
  ButtonLODActor.Enabled := False;
  ButtonMaterialLibraryInterface.Enabled := False;
  ButtonAdd.Enabled := False;
  ButtonRemove.Enabled := False;
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
  if Assigned(Value) then
  begin
    ListBoxLODActorLibrary.Enabled := True;
    ButtonAdd.Enabled := True;
    ButtonOpen.Enabled := True;
    ButtonSave.Enabled := True;
    FProject := Value;
    RefreshListBox;
  end;
end;

function TFormLODActorLibrary.GetSelected: TXLODActorLibItem;
begin
  if Assigned(FProject) then
    Result := FProject.Resource.LODActorLibrary.LibraryEntries[ListBoxLODActorLibrary.ItemIndex]
  else
    Result := nil;
end;

procedure TFormLODActorLibrary.RefreshListBox;
var
  I: Integer;
begin
  ListBoxLODActorLibrary.Clear;
  if Assigned(FProject) then
    for I := 0 to FProject.Resource.LODActorLibrary.Count - 1 do
      ListBoxLODActorLibrary.Items.Add(FProject.Resource.LODActorLibrary.LibraryEntries[I].LibActorName);
end;

procedure TFormLODActorLibrary.FormShow(Sender: TObject);
begin
  if Assigned(FProject) then
  begin
  end;
end;

procedure TFormLODActorLibrary.ButtonReloadClick(Sender: TObject);
var
  I, J: Integer;
  GameObject: TXGameObject;
begin
  if (Selected <> nil) and (Selected.LODActor <> nil) then
  begin
    Selected.Load;
    if Assigned(FProject) then
      for I := 0 to FProject.Players.Count - 1 do
        for J := 0 to FProject.Players.Player[I].CountOfGameObject - 1 do
        begin
          GameObject := FProject.Players.Player[I].GameObject[J];
          if GameObject.LODActor = Selected.LODActor then
          begin
            GameObject.UnRequestPools;
            GameObject.RequestPools;
          end;
        end;
  end;
end;

procedure TFormLODActorLibrary.ButtonFullReloadClick(Sender: TObject);
var
  I, J, K: Integer;
begin
  for I := 0 to FProject.Players.Count - 1 do
    for J := 0 to FProject.Players.Player[I].CountOfGameObject - 1 do
      FProject.Players.Player[I].GameObject[J].UnRequestPools;
  for K := 0 to FProject.Resource.LODActorLibrary.Count - 1 do
    if FProject.Resource.LODActorLibrary.LibraryEntries[K].LODActorLoaded then
    begin
      FProject.Resource.LODActorLibrary.LibraryEntries[K].Unload;
      FProject.Resource.LODActorLibrary.LibraryEntries[K].Load;
    end;
  for I := 0 to FProject.Players.Count - 1 do
    for J := 0 to FProject.Players.Player[I].CountOfGameObject - 1 do
      FProject.Players.Player[I].GameObject[J].RequestPools;
end;

procedure TFormLODActorLibrary.CheckBoxImpFBOClick(Sender: TObject);
var
  I, J: Integer;
  LODActor: TXLODActor;
begin
  for I := 0 to FProject.Resource.LODActorLibrary.Count - 1 do
    if FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActorLoaded then
    begin
      LODActor := FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActor;
      for J := 0 to LODActor.ActorCount - 1 do
        if LODActor.GetActor(J).Impostored then
          LODActor.GetActor(J).ImposterBuilder.FBOEnable := CheckBoxImpFBO.Checked;
    end;
end;

procedure TFormLODActorLibrary.CheckBoxImpMipMapClick(Sender: TObject);
var
  I, J: Integer;
  LODActor: TXLODActor;
begin
  for I := 0 to FProject.Resource.LODActorLibrary.Count - 1 do
    if FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActorLoaded then
    begin
      LODActor := FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActor;
      for J := 0 to LODActor.ActorCount - 1 do
        if LODActor.GetActor(J).Impostored then
        begin
          if CheckBoxImpMipMap.Checked then
            LODActor.GetActor(J).ImposterBuilder.MinFilter := miLinearMipmapLinear
          else
            LODActor.GetActor(J).ImposterBuilder.MinFilter := miLinear;
          LODActor.GetActor(J).ImposterBuilder.NotifyChange(Self);
        end;
    end;
end;

procedure TFormLODActorLibrary.CheckBoxImpPerpCorrClick(Sender: TObject);
var
  I, J: Integer;
  LODActor: TXLODActor;
  Options: TImposterOptions;
begin
  for I := 0 to FProject.Resource.LODActorLibrary.Count - 1 do
    if FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActorLoaded then
    begin
      LODActor := FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActor;
      for J := 0 to LODActor.ActorCount - 1 do
        if LODActor.GetActor(J).Impostored then
        begin
          Options := LODActor.GetActor(J).ImposterBuilder.ImposterOptions;
          if CheckBoxImpPerpCorr.Checked then
            Include(Options, impoPerspectiveCorrection)
          else
            Exclude(Options, impoPerspectiveCorrection);
          LODActor.GetActor(J).ImposterBuilder.ImposterOptions := Options;
        end;
    end;
end;

procedure TFormLODActorLibrary.CheckBoxImpMoreCoronasClick(Sender: TObject);
var
  I, J: Integer;
  LODActor: TXLODActor;
begin
  for I := 0 to FProject.Resource.LODActorLibrary.Count - 1 do
    if FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActorLoaded then
    begin
      LODActor := FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActor;
      for J := 0 to LODActor.ActorCount - 1 do
        if LODActor.GetActor(J).Impostored then
        begin
          LODActor.GetActor(J).ImposterBuilder.Coronas.Clear;
          LODActor.GetActor(J).ImposterBuilder.Coronas.Add;
          LODActor.GetActor(J).ImposterBuilder.Coronas[0].Samples := 8;
          if CheckBoxImpMoreCoronas.Checked then
          begin
            LODActor.GetActor(J).ImposterBuilder.Coronas.Add(15, 24);
            LODActor.GetActor(J).ImposterBuilder.Coronas.Add(30, 24);
            LODActor.GetActor(J).ImposterBuilder.Coronas.Add(45, 16);
            LODActor.GetActor(J).ImposterBuilder.Coronas.Add(60, 16);
            LODActor.GetActor(J).ImposterBuilder.Coronas.Add(85, 16);
          end;
        end;
    end;
end;

procedure TFormLODActorLibrary.CheckBoxImpRotatedClick(Sender: TObject);
var
  I, J: Integer;
  LODActor: TXLODActor;
  Options: TImposterOptions;
begin
  for I := 0 to FProject.Resource.LODActorLibrary.Count - 1 do
    if FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActorLoaded then
    begin
      LODActor := FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActor;
      for J := 0 to LODActor.ActorCount - 1 do
        if LODActor.GetActor(J).Impostored then
        begin
          Options := LODActor.GetActor(J).ImposterBuilder.ImposterOptions;
          if CheckBoxImpRotated.Checked then
            Include(Options, impoRotated)
          else
            Exclude(Options, impoRotated);
          LODActor.GetActor(J).ImposterBuilder.ImposterOptions := Options;
        end;
    end;
end;

procedure TFormLODActorLibrary.CheckBoxImpLocalLightingClick(Sender: TObject);
var
  I, J: Integer;
  LODActor: TXLODActor;
begin
  for I := 0 to FProject.Resource.LODActorLibrary.Count - 1 do
    if FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActorLoaded then
    begin
      LODActor := FProject.Resource.LODActorLibrary.LibraryEntries[I].LODActor;
      for J := 0 to LODActor.ActorCount - 1 do
        if LODActor.GetActor(J).Impostored then
          if CheckBoxImpLocalLighting.Checked then
            LODActor.GetActor(J).ImposterBuilder.Lighting := siblLocalLighting
          else
            LODActor.GetActor(J).ImposterBuilder.Lighting := siblStaticLighting;
    end;
end;

initialization

finalization
  ReleaseFormLODActorLibrary;

end.
