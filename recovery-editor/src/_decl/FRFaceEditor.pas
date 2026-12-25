unit FRFaceEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TRFaceEditor.TBEShininessTrackBarChange(Sender: TObject); {@0061A4A4}
begin
end;

procedure TRFaceEditor.CBPolygonModeChange(Sender: TObject); {@0061A4F0}
begin
end;

procedure TRFaceEditor.OnColorChange(Sender: TObject); {@0061A31C}
begin
end;

constructor TRFaceEditor.Create(AOwner: TComponent); {@0061A1EC}
begin
end;

destructor TRFaceEditor.Destroy; {@0061A29C}
begin
end;

procedure TRFaceEditor.SetOSWFaceProperties(const Value: TOSWFaceProperties); {@0061A534}
begin
end;

end.
