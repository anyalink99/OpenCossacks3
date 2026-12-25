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
    FFaceProps: TOSWFaceProperties;
    procedure OnColorChange(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetOSWFaceProperties(const Value: TOSWFaceProperties);
    property OSWFaceProperties: TOSWFaceProperties read FFaceProps write SetOSWFaceProperties;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

{$R *.dfm}

constructor TRFaceEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFaceProps := TOSWFaceProperties.Create(nil);
  CEAmbiant.OnChange := OnColorChange;
  CEDiffuse.OnChange := OnColorChange;
  CEEmission.OnChange := OnColorChange;
  CESpecular.OnChange := OnColorChange;
  PageControl.DoubleBuffered := True;
end;

destructor TRFaceEditor.Destroy;
begin
  FFaceProps.Free;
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
      FFaceProps.Ambient.Color := CEAmbiant.Color;
      AddBitmapFor(CEDiffuse);
      FFaceProps.Diffuse.Color := CEDiffuse.Color;
      AddBitmapFor(CEEmission);
      FFaceProps.Emission.Color := CEEmission.Color;
      AddBitmapFor(CESpecular);
      FFaceProps.Specular.Color := CESpecular.Color;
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
    FFaceProps.Shininess := TBEShininess.Value;
    if Assigned(FOnChange) then
      FOnChange(Self);
  end;
end;

procedure TRFaceEditor.CBPolygonModeChange(Sender: TObject);
begin
  if not FUpdating then
  begin
    FFaceProps.PolygonMode := TPolygonMode(CBPolygonMode.ItemIndex);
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
