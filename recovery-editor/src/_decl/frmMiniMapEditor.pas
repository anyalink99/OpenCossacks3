unit frmMiniMapEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMiniMap;

type
  TMiniMapEditor = class(TForm)
    LabelImageWidth: TLabel;
    EditImageWidth: TEdit;
    LabelImageHeight: TLabel;
    EditImageHeight: TEdit;
    CheckBoxFrustumVisible: TCheckBox;
    LabelWidth: TLabel;
    EditWidth: TEdit;
    LabelHeight: TLabel;
    EditHeight: TEdit;
    LabelVAlign: TLabel;
    ComboBoxVAlign: TComboBox;
    LabelHAlign: TLabel;
    ComboBoxHAlign: TComboBox;
    LabelPosition: TLabel;
    EditPosition: TEdit;
    ButtonPosition: TButton;
    CheckBoxVisible: TCheckBox;
    CheckBoxFrustumAntiAliased: TCheckBox;
    LabelFrustumLineColor: TLabel;
    EditFrustumLineColor: TEdit;
    ButtonFrustumLineColor: TButton;
    LabelLinePattern: TLabel;
    EditFrustumLinePattern: TEdit;
    LabelFrustumLineWidth: TLabel;
    EditFrustumLineWidth: TEdit;
    CheckBoxLineVisible: TCheckBox;
    ButtonSave: TButton;
    ButtonOpen: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonEditPrimitives: TButton;
    procedure ComboBoxVAlignChange(Sender: TObject);
    procedure EditImageWidthChange(Sender: TObject);
    procedure EditImageHeightChange(Sender: TObject);
    procedure CheckBoxFrustumVisibleClick(Sender: TObject);
    procedure EditWidthChange(Sender: TObject);
    procedure EditHeightChange(Sender: TObject);
    procedure ComboBoxHAlignChange(Sender: TObject);
    procedure ButtonPositionClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxFrustumAntiAliasedClick(Sender: TObject);
    procedure ButtonFrustumLineColorClick(Sender: TObject);
    procedure EditFrustumLinePatternChange(Sender: TObject);
    procedure EditFrustumLineWidthChange(Sender: TObject);
    procedure CheckBoxLineVisibleClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonEditPrimitivesClick(Sender: TObject);
  private
    FMiniMap: TXMiniMap;
    procedure SetMiniMap(Value: TXMiniMap);
  published
    property MiniMap: TXMiniMap read FMiniMap write SetMiniMap;
  end;

function FormMiniMapEditor: TMiniMapEditor;
procedure ReleaseMiniMapEditor;

implementation

procedure TMiniMapEditor.ComboBoxVAlignChange(Sender: TObject); {@007147A8}
begin
end;

procedure TMiniMapEditor.EditImageWidthChange(Sender: TObject); {@007147D0}
begin
end;

procedure TMiniMapEditor.EditImageHeightChange(Sender: TObject); {@00714838}
begin
end;

procedure TMiniMapEditor.CheckBoxFrustumVisibleClick(Sender: TObject); {@007148A0}
begin
end;

procedure TMiniMapEditor.EditWidthChange(Sender: TObject); {@007148C8}
begin
end;

procedure TMiniMapEditor.EditHeightChange(Sender: TObject); {@0071493C}
begin
end;

procedure TMiniMapEditor.ComboBoxHAlignChange(Sender: TObject); {@007149B0}
begin
end;

procedure TMiniMapEditor.ButtonPositionClick(Sender: TObject); {@007149D8}
begin
end;

procedure TMiniMapEditor.CheckBoxVisibleClick(Sender: TObject); {@00714AC4}
begin
end;

procedure TMiniMapEditor.CheckBoxFrustumAntiAliasedClick(Sender: TObject); {@00714AEC}
begin
end;

procedure TMiniMapEditor.ButtonFrustumLineColorClick(Sender: TObject); {@00714B18}
begin
end;

procedure TMiniMapEditor.EditFrustumLinePatternChange(Sender: TObject); {@00714BD0}
begin
end;

procedure TMiniMapEditor.EditFrustumLineWidthChange(Sender: TObject); {@00714C3C}
begin
end;

procedure TMiniMapEditor.CheckBoxLineVisibleClick(Sender: TObject); {@00714CB4}
begin
end;

procedure TMiniMapEditor.ButtonOpenClick(Sender: TObject); {@00714CE0}
begin
end;

procedure TMiniMapEditor.ButtonSaveClick(Sender: TObject); {@00714D58}
begin
end;

procedure TMiniMapEditor.ButtonEditPrimitivesClick(Sender: TObject); {@00714DC4}
begin
end;

procedure TMiniMapEditor.SetMiniMap(Value: TXMiniMap); {@00714230}
begin
end;

function FormMiniMapEditor: TMiniMapEditor; {@007141F0}
begin
end;

procedure ReleaseMiniMapEditor; {@00714214}
begin
end;

end.
