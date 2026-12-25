unit FRFaceEditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, ImgList,
  FRTrackBarEdit, FRColorEditor, OSWTexture, OSWState;

type
  // Edits the colors, the shininess and the polygon mode of one side of a material
  TRFaceEditor = class(TFrame)
    PageControl: TPageControl;
    TSAmbient: TTabSheet;
    TSDiffuse: TTabSheet;
    TSEmission: TTabSheet;
    TSSpecular: TTabSheet;
    CEAmbiant: TRColorEditor;
    Label1: TLabel;
    TBEShininess: TRTrackBarEdit;
    ImageList: TImageList;
    CEDiffuse: TRColorEditor;
    CEEmission: TRColorEditor;
    CESpecular: TRColorEditor;
    Label2: TLabel;
    CBPolygonMode: TComboBox;
    procedure TBEShininessTrackBarChange(Sender: TObject);
    procedure CBPolygonModeChange(Sender: TObject);
  private
    FOnChange: TNotifyEvent;
    FUpdating: Boolean;
    FFaceProperties: TOSWFaceProperties;
    procedure OnColorChange(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetOSWFaceProperties(const Value: TOSWFaceProperties);
    property OSWFaceProperties: TOSWFaceProperties read FFaceProperties write SetOSWFaceProperties;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

{$R *.dfm}

constructor TRFaceEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFaceProperties := TOSWFaceProperties.Create(nil);
  CEAmbiant.OnChange := OnColorChange;
  CEDiffuse.OnChange := OnColorChange;
  CEEmission.OnChange := OnColorChange;
  CESpecular.OnChange := OnColorChange;
  PageControl.DoubleBuffered := True;
end;

destructor TRFaceEditor.Destroy;
begin
  FFaceProperties.Free;
  inherited Destroy;
end;

procedure TRFaceEditor.OnColorChange(Sender: TObject);
var
  Bitmap: TBitmap;
  BitmapRect: TRect;

  procedure AddBitmapFor(ColorEditor: TRColorEditor);
  begin
    with Bitmap.Canvas do
    begin
      Brush.Color := ColorEditor.PAPreview.Color;
      FillRect(BitmapRect);
    end;
    ImageList.Add(Bitmap, nil);
  end;

begin
  if not FUpdating then
  begin
    // The tabs show the colors as icons
    Bitmap := TBitmap.Create;
    try
      Bitmap.Width := 16;
      Bitmap.Height := 16;
      BitmapRect := Rect(0, 0, 16, 16);
      ImageList.Clear;
      AddBitmapFor(CEAmbiant);
      FFaceProperties.Ambient.Color := CEAmbiant.Color;
      AddBitmapFor(CEDiffuse);
      FFaceProperties.Diffuse.Color := CEDiffuse.Color;
      AddBitmapFor(CEEmission);
      FFaceProperties.Emission.Color := CEEmission.Color;
      AddBitmapFor(CESpecular);
      FFaceProperties.Specular.Color := CESpecular.Color;
    finally
      Bitmap.Free;
    end;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

procedure TRFaceEditor.TBEShininessTrackBarChange(Sender: TObject);
begin
  if not FUpdating then
  begin
    TBEShininess.TrackBarChange(Sender);
    FFaceProperties.Shininess := TBEShininess.Value;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

procedure TRFaceEditor.CBPolygonModeChange(Sender: TObject);
begin
  if not FUpdating then
  begin
    FFaceProperties.PolygonMode := TPolygonMode(CBPolygonMode.ItemIndex);
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

procedure TRFaceEditor.SetOSWFaceProperties(const Value: TOSWFaceProperties);
begin
  FUpdating := True;
  try
    CEAmbiant.Color := Value.Ambient.Color;
    CEDiffuse.Color := Value.Diffuse.Color;
    CEEmission.Color := Value.Emission.Color;
    CESpecular.Color := Value.Specular.Color;
    TBEShininess.Value := Value.Shininess;
    CBPolygonMode.ItemIndex := Integer(Value.PolygonMode);
  finally
    FUpdating := False;
  end;
  OnColorChange(Self);
  TBEShininessTrackBarChange(Self);
  CBPolygonModeChange(Self);
end;

end.
