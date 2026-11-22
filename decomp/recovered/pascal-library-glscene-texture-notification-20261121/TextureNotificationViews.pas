unit TextureNotificationViews;

interface

uses Classes, GLScene, GLMisc, GLTexture;

type
  { Borrowed views. Objects and their user lists are allocated and freed
    by the native material and scene types. }
  TMaterialNotificationView = class
  private
    FOwner: TPersistent;
    FOtherFields: array[0..67] of Byte;
    property Owner: TPersistent read FOwner;
  public
    procedure NotifyTexMapChange(Sender: TObject);
  end;

  TLibMaterialNotificationView = class
  private
    FFieldsBeforeUsers: array[0..7] of Byte;
    userList: TList;
    FFieldsBeforeNotifying: array[0..95] of Byte;
    notifying: Boolean;
    FFieldsAfterNotifying: array[0..18] of Byte;
  public
    procedure NotifyUsersOfTexMapChange;
  end;

  TStructureNotificationView = class
  protected
    procedure Slot00; virtual; abstract;
    procedure Slot04; virtual; abstract;
    procedure Slot08; virtual; abstract;
    procedure Slot0C; virtual; abstract;
    procedure Slot10; virtual; abstract;
    procedure Slot14; virtual; abstract;
    procedure Slot18; virtual; abstract;
    procedure Slot1C; virtual; abstract;
    procedure Slot20; virtual; abstract;
    procedure Slot24; virtual; abstract;
    procedure Slot28; virtual; abstract;
    procedure Slot2C; virtual; abstract;
    procedure Slot30; virtual; abstract;
    procedure Slot34; virtual; abstract;
    procedure Slot38; virtual; abstract;
    procedure Slot3C; virtual; abstract;
    procedure Slot40; virtual; abstract;
    procedure Slot44; virtual; abstract;
    procedure Slot48; virtual; abstract;
    procedure Slot4C; virtual; abstract;
    procedure Slot50; virtual; abstract;
    procedure Slot54; virtual; abstract;
    procedure Slot58; virtual; abstract;
    procedure Slot5C; virtual; abstract;
    procedure Slot60; virtual; abstract;
    procedure Slot64; virtual; abstract;
    procedure Slot68; virtual; abstract;
    procedure Slot6C; virtual; abstract;
    procedure Slot70; virtual; abstract;
    procedure Slot74; virtual; abstract;
    procedure Slot78; virtual; abstract;
    procedure Slot7C; virtual; abstract;
    procedure Slot80; virtual; abstract;
    procedure Slot84; virtual; abstract;
    procedure Slot88; virtual; abstract;
    procedure Slot8C; virtual; abstract;
    procedure Slot90; virtual; abstract;
    procedure Slot94; virtual; abstract;
    procedure Slot98; virtual; abstract;
    procedure Slot9C; virtual; abstract;
  public
    procedure StructureChanged; virtual; abstract;
  end;

implementation

procedure TMaterialNotificationView.NotifyTexMapChange(Sender : TObject);
begin
   if Assigned(Owner) then
      if Owner is TGLBaseSceneObject then
         TStructureNotificationView(Owner).StructureChanged
      else if Owner is TGLLibMaterial then
         TLibMaterialNotificationView(Owner).NotifyUsersOfTexMapChange;
end;

procedure TLibMaterialNotificationView.NotifyUsersOfTexMapChange;
var
   i : Integer;
   obj : TObject;
begin
   if notifying then Exit;
   notifying:=True;
   try
      for i:=0 to userList.Count-1 do begin
         obj:=TObject(userList[i]);
         if obj is TGLMaterial then
            TMaterialNotificationView(userList[i]).NotifyTexMapChange(Self)
         else if obj is TGLLibMaterial then
            TLibMaterialNotificationView(userList[i]).NotifyUsersOfTexMapChange
         else if obj is TGLUpdateAbleObject then
            TGLUpdateAbleObject(userList[i]).NotifyChange(Self)
         else if obj is TGLUpdateAbleComponent then
            TGLUpdateAbleComponent(userList[i]).NotifyChange(Self);
      end;
   finally
      notifying:=False;
   end;
end;

end.
