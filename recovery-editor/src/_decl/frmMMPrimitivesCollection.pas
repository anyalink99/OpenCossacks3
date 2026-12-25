unit frmMMPrimitivesCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Buttons, Spin,
  ExtDlgs, XMMPrimitives;

type
  TFrmMMPrimitivesCollection = class(TForm)
    PanelImage: TPanel;
    ImageMaterial: TImage;
    OpenPictureDialog: TOpenPictureDialog;
    PanelSetup: TPanel;
    LabelPrimitiveName: TLabel;
    LabelPrimitiveUV_LT: TLabel;
    LabelPrimitiveUV_BR: TLabel;
    LabelCriticalScale: TLabel;
    LabelCriticalColor: TLabel;
    EditPrimitiveName: TEdit;
    EditCriticalScale: TEdit;
    PanelSetupBottom: TPanel;
    BevelPanelSetupTop: TBevel;
    ButtonLoadImage: TSpeedButton;
    ButtonEditMaterial: TButton;
    ButtonRemovePrimitive: TButton;
    ButtonAddPrimitive: TButton;
    PanelSetupTop: TPanel;
    BevelPanelSetupBottom: TBevel;
    LabelPrimitivesList: TLabel;
    PanelSetupLeft: TPanel;
    ListBoxPrimitives: TListBox;
    StaticTextCriticalColor: TStaticText;
    StaticTextCriticalColorInd: TStaticText;
    EditPrimitiveUV_LTX: TSpinEdit;
    EditPrimitiveUV_LTY: TSpinEdit;
    EditPrimitiveUV_RBX: TSpinEdit;
    EditPrimitiveUV_RBY: TSpinEdit;
    LabelSize: TLabel;
    StaticTextSize: TStaticText;
    Label1: TLabel;
    Label2: TLabel;
    procedure ListBoxPrimitivesClick(Sender: TObject);
    procedure EditPrimitiveNameChange(Sender: TObject);
    procedure EditPrimitiveUVChange(Sender: TObject);
    procedure EditCriticalScaleChange(Sender: TObject);
    procedure ButtonAddPrimitiveClick(Sender: TObject);
    procedure ButtonRemovePrimitiveClick(Sender: TObject);
    procedure ButtonEditMaterialClick(Sender: TObject);
    procedure ButtonLoadImageClick(Sender: TObject);
    procedure StaticTextCriticalColorDblClick(Sender: TObject);
    procedure ImageMaterialMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ImageMaterialMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
  private
    FPrimitiveCollection: TXMMPrimitiveCollection;
    FSelectionRect: TRect;
    procedure RefreshSelected;
    procedure RefreshCollection;
    procedure SetPrimitiveCollection(Value: TXMMPrimitiveCollection);
    function GetSelected: TXMMPrimitiveItem;
    procedure SetSelected(Value: TXMMPrimitiveItem);
    function GetImageLoaded: Boolean;
    procedure DrawRect(Item: TXMMPrimitiveItem);
  public
    property PrimitiveCollection: TXMMPrimitiveCollection read FPrimitiveCollection write SetPrimitiveCollection;
    property Selected: TXMMPrimitiveItem read GetSelected write SetSelected;
    property ImageLoaded: Boolean read GetImageLoaded;
  end;

function FormMMPrimitivesCollection: TFrmMMPrimitivesCollection;
procedure ReleaseFormMMPrimitivesCollection;

implementation

procedure TFrmMMPrimitivesCollection.ListBoxPrimitivesClick(Sender: TObject); {@007132BC}
begin
end;

procedure TFrmMMPrimitivesCollection.EditPrimitiveNameChange(Sender: TObject); {@007132C4}
begin
end;

procedure TFrmMMPrimitivesCollection.EditPrimitiveUVChange(Sender: TObject); {@00713368}
begin
end;

procedure TFrmMMPrimitivesCollection.EditCriticalScaleChange(Sender: TObject); {@007135CC}
begin
end;

procedure TFrmMMPrimitivesCollection.ButtonAddPrimitiveClick(Sender: TObject); {@0071363C}
begin
end;

procedure TFrmMMPrimitivesCollection.ButtonRemovePrimitiveClick(Sender: TObject); {@00713664}
begin
end;

procedure TFrmMMPrimitivesCollection.ButtonEditMaterialClick(Sender: TObject); {@00713690}
begin
end;

procedure TFrmMMPrimitivesCollection.ButtonLoadImageClick(Sender: TObject); {@007136B4}
begin
end;

procedure TFrmMMPrimitivesCollection.StaticTextCriticalColorDblClick(Sender: TObject); {@00713764}
begin
end;

procedure TFrmMMPrimitivesCollection.ImageMaterialMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@007138A0}
begin
end;

procedure TFrmMMPrimitivesCollection.ImageMaterialMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); {@00713938}
begin
end;

procedure TFrmMMPrimitivesCollection.RefreshSelected; {@00712B9C}
begin
end;

procedure TFrmMMPrimitivesCollection.RefreshCollection; {@007130D8}
begin
end;

procedure TFrmMMPrimitivesCollection.SetPrimitiveCollection(Value: TXMMPrimitiveCollection); {@00713230}
begin
end;

function TFrmMMPrimitivesCollection.GetSelected: TXMMPrimitiveItem; {@0071324C}
begin
end;

procedure TFrmMMPrimitivesCollection.SetSelected(Value: TXMMPrimitiveItem); {@00713288}
begin
end;

function TFrmMMPrimitivesCollection.GetImageLoaded: Boolean; {@00713894}
begin
end;

procedure TFrmMMPrimitivesCollection.DrawRect(Item: TXMMPrimitiveItem); {@007139D4}
begin
end;

function FormMMPrimitivesCollection: TFrmMMPrimitivesCollection; {@00712B78}
begin
end;

procedure ReleaseFormMMPrimitivesCollection;
begin
end;

end.
