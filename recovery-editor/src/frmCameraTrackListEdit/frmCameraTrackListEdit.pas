unit frmCameraTrackListEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XCameraTrack;

type
  TCameraTrackListEditForm = class(TForm)
    ListBoxListBoxCameraTracks: TListBox;
    ButtonAdd: TButton;
    ButtonDelete: TButton;
    ButtonEdit: TButton;
    ButtonClear: TButton;
    CheckBoxEnable: TCheckBox;
    ButtonSetCurrent: TButton;
    ButtonLoad: TButton;
    ButtonSave: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonClearClick(Sender: TObject);
    procedure ButtonSetCurrentClick(Sender: TObject);
    procedure CheckBoxEnableClick(Sender: TObject);
    procedure ListBoxListBoxCameraTracksClick(Sender: TObject);
    procedure ButtonLoadClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    FCameraTrackList: TXCameraTrackList;
    FOnChange: TNotifyEvent;
    procedure SetCameraTrackList(Value: TXCameraTrackList);
  public
    procedure UpdateData;
  published
    property CameraTrackList: TXCameraTrackList read FCameraTrackList write SetCameraTrackList;
  end;

procedure ReleaseCameraTrackListEditForm;
function CameraTrackListEditForm: TCameraTrackListEditForm;

implementation

uses
  frmCameraTrackEdit, frmCameraTrackPointEdit;

{$R *.dfm}

var
  vCameraTrackListEditForm: TCameraTrackListEditForm;

procedure ReleaseCameraTrackListEditForm;
begin
  if vCameraTrackListEditForm <> nil then
  begin
    vCameraTrackListEditForm.Free;
    vCameraTrackListEditForm := nil;
  end;
end;

function CameraTrackListEditForm: TCameraTrackListEditForm;
begin
  if vCameraTrackListEditForm = nil then
    vCameraTrackListEditForm := TCameraTrackListEditForm.Create(nil);
  Result := vCameraTrackListEditForm;
end;

procedure TCameraTrackListEditForm.SetCameraTrackList(Value: TXCameraTrackList);
begin
  FCameraTrackList := Value;
  UpdateData;
end;

procedure TCameraTrackListEditForm.UpdateData;
var
  I: Integer;
begin
  if FCameraTrackList <> nil then
  begin
    ListBoxListBoxCameraTracks.Clear;
    for I := 0 to FCameraTrackList.Count - 1 do
      ListBoxListBoxCameraTracks.Items.Add(FCameraTrackList.Get(I).Name);
    ListBoxListBoxCameraTracks.ItemIndex := FCameraTrackList.CurrentTrackIndex;
    CheckBoxEnable.Checked := FCameraTrackList.Enable;
  end;
end;

procedure TCameraTrackListEditForm.ButtonAddClick(Sender: TObject);
var
  CameraTrack: TXCameraTrack;
begin
  if FCameraTrackList <> nil then
  begin
    CameraTrack := FCameraTrackList.Add;
    CameraTrack.Name := InputBox('CameraTrack', 'Name', 'CameraTrack' + IntToStr(FCameraTrackList.Count - 1));
    CameraTrackEditForm.CameraTrack := CameraTrack;
    CameraTrackEditForm.Show;
    UpdateData;
  end;
end;

procedure TCameraTrackListEditForm.ButtonDeleteClick(Sender: TObject);
begin
  if (FCameraTrackList <> nil) and (ListBoxListBoxCameraTracks.ItemIndex >= 0) then
  begin
    FCameraTrackList.Delete(ListBoxListBoxCameraTracks.ItemIndex);
    CameraTrackEditForm.CameraTrack := nil;
    CameraTrackEditForm.Hide;
    UpdateData;
  end;
end;

procedure TCameraTrackListEditForm.ButtonEditClick(Sender: TObject);
begin
  if (FCameraTrackList <> nil) and (ListBoxListBoxCameraTracks.ItemIndex >= 0) then
  begin
    CameraTrackEditForm.CameraTrack := FCameraTrackList.Get(ListBoxListBoxCameraTracks.ItemIndex);
    CameraTrackEditForm.Show;
  end;
end;

procedure TCameraTrackListEditForm.ButtonClearClick(Sender: TObject);
begin
  if FCameraTrackList <> nil then
  begin
    FCameraTrackList.Clear;
    CameraTrackEditForm.UpdateData;
    CameraTrackPointEdit.Hide;
    UpdateData;
  end;
end;

procedure TCameraTrackListEditForm.ButtonSetCurrentClick(Sender: TObject);
begin
  if (FCameraTrackList <> nil) and (ListBoxListBoxCameraTracks.ItemIndex >= 0) then
    FCameraTrackList.CurrentTrackIndex := ListBoxListBoxCameraTracks.ItemIndex;
end;

procedure TCameraTrackListEditForm.CheckBoxEnableClick(Sender: TObject);
begin
  if FCameraTrackList <> nil then
    FCameraTrackList.Enable := CheckBoxEnable.Checked;
end;

procedure TCameraTrackListEditForm.ListBoxListBoxCameraTracksClick(Sender: TObject);
begin
  ButtonEditClick(Sender);
  ButtonSetCurrentClick(Sender);
end;

procedure TCameraTrackListEditForm.ButtonLoadClick(Sender: TObject);
begin
  if (FCameraTrackList <> nil) and OpenDialog.Execute then
  begin
    FCameraTrackList.LoadFromBinFile(OpenDialog.FileName);
    UpdateData;
  end;
end;

procedure TCameraTrackListEditForm.ButtonSaveClick(Sender: TObject);
begin
  if (FCameraTrackList <> nil) and SaveDialog.Execute then
    FCameraTrackList.SaveToBinFile(SaveDialog.FileName);
end;

procedure TCameraTrackListEditForm.FormActivate(Sender: TObject);
begin
  UpdateData;
end;

initialization

finalization
  ReleaseCameraTrackListEditForm;

end.
