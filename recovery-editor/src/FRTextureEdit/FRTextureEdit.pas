unit FRTextureEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons,
  OSWTexture, OSWMisc;

type
  TRTextureEdit = class(TFrame)
    Label2: TLabel;
    SBEditImage: TSpeedButton;
    CBMagFilter: TComboBox;
    Label3: TLabel;
    Label4: TLabel;
    CBMinFilter: TComboBox;
    CBTextureMode: TComboBox;
    Label1: TLabel;
    Label5: TLabel;
    CBTextureWrap: TComboBox;
    CBDisabled: TCheckBox;
    CBImageClass: TComboBox;
    CBImageAlpha: TComboBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    CBCompression: TComboBox;
    CBFilteringQuality: TComboBox;
    CBMappingMode: TComboBox;
    EDMapS: TEdit;
    SBMapSEdit: TSpeedButton;
    EDMapT: TEdit;
    SBMapTEdit: TSpeedButton;
    CBTextureFormat: TComboBox;
    procedure CBMagFilterChange(Sender: TObject);
    procedure CBMinFilterChange(Sender: TObject);
    procedure CBTextureModeChange(Sender: TObject);
    procedure CBTextureWrapChange(Sender: TObject);
    procedure CBDisabledClick(Sender: TObject);
    procedure SBEditImageClick(Sender: TObject);
    procedure CBImageClassChange(Sender: TObject);
    procedure CBImageAlphaChange(Sender: TObject);
    procedure CBCompressionChange(Sender: TObject);
    procedure CBFilteringQualityChange(Sender: TObject);
    procedure CBMappingModeChange(Sender: TObject);
    procedure SBMapSEditClick(Sender: TObject);
    procedure SBMapTEditClick(Sender: TObject);
    procedure CBTextureFormatChange(Sender: TObject);
  private
    FTexture: TOSWTexture;
    FOnChange: TNotifyEvent;
    FChanging: Boolean;
    procedure SetTexture(const Value: TOSWTexture);
  protected
    procedure DoOnChange; virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Texture: TOSWTexture read FTexture write SetTexture;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

uses
  FVectorEditor;

{$R *.dfm}

constructor TRTextureEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTexture := TOSWTexture.Create(Self);
  SetTexture(FTexture);
  SetOSWTextureImageClassesToStrings(CBImageClass.Items);
end;

destructor TRTextureEdit.Destroy;
begin
  FTexture.Free;
  inherited Destroy;
end;

procedure TRTextureEdit.SetTexture(const Value: TOSWTexture);
begin
  FTexture.Assign(Value);
  FChanging := True;
  try
    with CBImageClass do
      ItemIndex := Items.IndexOfObject(Pointer(FTexture.ClassType));
    CBImageAlpha.ItemIndex := Integer(FTexture.ImageAlpha);
    CBMagFilter.ItemIndex := Integer(FTexture.MagFilter);
    CBMinFilter.ItemIndex := Integer(FTexture.MinFilter);
    CBTextureMode.ItemIndex := Integer(FTexture.TextureMode);
    CBTextureWrap.ItemIndex := Integer(FTexture.TextureWrap);
    CBDisabled.Checked := FTexture.Disabled;
    CBCompression.ItemIndex := Integer(FTexture.Compression);
    CBFilteringQuality.ItemIndex := Integer(FTexture.FilteringQuality);
    CBMappingMode.ItemIndex := Integer(FTexture.MappingMode);
    EDMapS.Text := FTexture.MappingSCoordinates.AsString;
    EDMapT.Text := FTexture.MappingTCoordinates.AsString;
    CBTextureFormat.ItemIndex := Integer(FTexture.TextureFormat);
  finally
    FChanging := False;
    DoOnChange;
  end;
end;

procedure TRTextureEdit.DoOnChange;
begin
  if (not FChanging) and Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TRTextureEdit.CBImageClassChange(Sender: TObject);
var
  ClassOfImage: TOSWTextureImageClass;
  Image: TOSWTextureImage;
begin
  if not FChanging then
  begin
    with CBImageClass do
      ClassOfImage := TOSWTextureImageClass(Items.Objects[ItemIndex]);
    if FTexture.Image.ClassType <> ClassOfImage then
    begin
      Image := ClassOfImage.Create(Self);
      FTexture.Image := Image;
      Image.Free;
    end;
    DoOnChange;
  end;
end;

procedure TRTextureEdit.CBImageAlphaChange(Sender: TObject);
begin
  FTexture.ImageAlpha := TOSWTextureImageAlpha(CBImageAlpha.ItemIndex);
  DoOnChange;
end;

procedure TRTextureEdit.CBMagFilterChange(Sender: TObject);
begin
  FTexture.MagFilter := TGLMagFilter(CBMagFilter.ItemIndex);
  DoOnChange;
end;

procedure TRTextureEdit.CBMinFilterChange(Sender: TObject);
begin
  FTexture.MinFilter := TGLMinFilter(CBMinFilter.ItemIndex);
  DoOnChange;
end;

procedure TRTextureEdit.CBTextureModeChange(Sender: TObject);
begin
  FTexture.TextureMode := TOSWTextureMode(CBTextureMode.ItemIndex);
  DoOnChange;
end;

procedure TRTextureEdit.CBTextureWrapChange(Sender: TObject);
begin
  FTexture.TextureWrap := TOSWTextureWrap(CBTextureWrap.ItemIndex);
  DoOnChange;
end;

procedure TRTextureEdit.CBDisabledClick(Sender: TObject);
begin
  FTexture.Disabled := CBDisabled.Checked;
  DoOnChange;
end;

procedure TRTextureEdit.SBEditImageClick(Sender: TObject);
begin
  FTexture.Image.Edit;
end;

procedure TRTextureEdit.CBCompressionChange(Sender: TObject);
begin
  FTexture.Compression := TOSWTextureCompression(CBCompression.ItemIndex);
  DoOnChange;
end;

procedure TRTextureEdit.CBFilteringQualityChange(Sender: TObject);
begin
  FTexture.FilteringQuality := TOSWTextureFilteringQuality(CBFilteringQuality.ItemIndex);
  DoOnChange;
end;

procedure TRTextureEdit.CBMappingModeChange(Sender: TObject);
begin
  FTexture.MappingMode := TOSWTextureMappingMode(CBMappingMode.ItemIndex);
  DoOnChange;
end;

procedure TRTextureEdit.SBMapSEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  X := FTexture.MappingSCoordinates.X;
  Y := FTexture.MappingSCoordinates.Y;
  Z := FTexture.MappingSCoordinates.Z;
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    FTexture.MappingSCoordinates.X := X;
    FTexture.MappingSCoordinates.Y := Y;
    FTexture.MappingSCoordinates.Z := Z;
    EDMapS.Text := FTexture.MappingSCoordinates.AsString;
  end;
  DoOnChange;
end;

procedure TRTextureEdit.SBMapTEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  X := FTexture.MappingTCoordinates.X;
  Y := FTexture.MappingTCoordinates.Y;
  Z := FTexture.MappingTCoordinates.Z;
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    FTexture.MappingTCoordinates.X := X;
    FTexture.MappingTCoordinates.Y := Y;
    FTexture.MappingTCoordinates.Z := Z;
    EDMapT.Text := FTexture.MappingTCoordinates.AsString;
  end;
  DoOnChange;
end;

procedure TRTextureEdit.CBTextureFormatChange(Sender: TObject);
begin
  FTexture.TextureFormat := TOSWTextureFormat(CBTextureFormat.ItemIndex);
  DoOnChange;
end;

end.
