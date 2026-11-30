unit GB004EA0F8_R2a;
interface
uses Classes;
type
TOSWUpdateAbleObject = class(TPersistent)
public
  constructor Create(AOwner: TPersistent); virtual;
  procedure NotifyChange(Sender: TObject); virtual;
end;
TOSWTextureImage = class(TOSWUpdateAbleObject)
public
  constructor Create(AOwner: TPersistent); override;
  procedure NotifyChange(Sender: TObject); override;
  procedure dep_004EA0C4; virtual;
  procedure Abstract18; virtual; abstract;
  procedure Abstract1C; virtual; abstract;
  procedure Abstract20; virtual; abstract;
  procedure dep_004EA144; virtual;
  class function FriendlyName: string; virtual; abstract;
  class function FriendlyDescription: string; virtual;
end;
implementation
constructor TOSWUpdateAbleObject.Create(AOwner: TPersistent); begin end;
procedure TOSWUpdateAbleObject.NotifyChange(Sender: TObject); begin end;
constructor TOSWTextureImage.Create(AOwner: TPersistent); begin end;
procedure TOSWTextureImage.NotifyChange(Sender: TObject); begin end;
procedure TOSWTextureImage.dep_004EA0C4; begin end;
procedure TOSWTextureImage.dep_004EA144; begin end;
class function TOSWTextureImage.FriendlyDescription: string;
begin
  Result := FriendlyName;
end;
end.
