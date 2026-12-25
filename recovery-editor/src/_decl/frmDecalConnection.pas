unit frmDecalConnection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWVectorLists, XDecalSet,
  XProject;

type
  TDecalConnectionForm = class(TForm)
    GroupBoxPositions: TGroupBox;
    LabelX: TLabel;
    LabelZ: TLabel;
    ListBoxPositions: TListBox;
    ButtonLoadPositions: TButton;
    EditX: TEdit;
    EditZ: TEdit;
    ButtonSavePositions: TButton;
    ButtonEdit: TButton;
    ButtonAdd: TButton;
    GroupBoxDecals: TGroupBox;
    ListBoxDecals: TListBox;
    ButtonLoadDecals: TButton;
    ButtonPutDecals: TButton;
    ButtonClearDecals: TButton;
    ButtonDeletePosition: TButton;
    CheckBoxSameRoad: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ButtonLoadPositionsClick(Sender: TObject);
    procedure ButtonSavePositionsClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ListBoxPositionsClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonLoadDecalsClick(Sender: TObject);
    procedure ListBoxDecalsClick(Sender: TObject);
    procedure ButtonPutDecalsClick(Sender: TObject);
    procedure ButtonClearDecalsClick(Sender: TObject);
    procedure ButtonDeletePositionClick(Sender: TObject);
    procedure CheckBoxSameRoadClick(Sender: TObject);
  private
    FProject: TObject;
    FDecalSet: TXDecalSet;
    FSameRoad: Boolean;
    FRandKey: Int64;
    FPositions: TAffineVectorList;
    procedure SetProject(Value: TObject);
    procedure LoadPositions(AFileName: string);
    procedure SavePositions(AFileName: string);
    procedure RefreshListBoxPositions;
    procedure RefreshListBoxDecals;
  published
    property Project: TObject read FProject write SetProject;
    property DecalSet: TXDecalSet read FDecalSet write FDecalSet;
    property SameRoad: Boolean read FSameRoad write FSameRoad;
    property RandKey: Int64 read FRandKey write FRandKey;
  end;

function DecalConnectionForm: TDecalConnectionForm;

implementation

procedure TDecalConnectionForm.FormCreate(Sender: TObject); {@00747C14}
begin
end;

procedure TDecalConnectionForm.FormDestroy(Sender: TObject); {@00747C44}
begin
end;

procedure TDecalConnectionForm.ButtonLoadPositionsClick(Sender: TObject); {@00748028}
begin
end;

procedure TDecalConnectionForm.ButtonSavePositionsClick(Sender: TObject); {@00748040}
begin
end;

procedure TDecalConnectionForm.ButtonEditClick(Sender: TObject); {@00748058}
begin
end;

procedure TDecalConnectionForm.ListBoxPositionsClick(Sender: TObject); {@00748110}
begin
end;

procedure TDecalConnectionForm.ButtonAddClick(Sender: TObject); {@007481D0}
begin
end;

procedure TDecalConnectionForm.ButtonLoadDecalsClick(Sender: TObject); {@00748298}
begin
end;

procedure TDecalConnectionForm.ListBoxDecalsClick(Sender: TObject); {@007482C4}
begin
end;

procedure TDecalConnectionForm.ButtonPutDecalsClick(Sender: TObject); {@007482FC}
begin
end;

procedure TDecalConnectionForm.ButtonClearDecalsClick(Sender: TObject); {@00748398}
begin
end;

procedure TDecalConnectionForm.ButtonDeletePositionClick(Sender: TObject); {@007483B0}
begin
end;

procedure TDecalConnectionForm.CheckBoxSameRoadClick(Sender: TObject); {@007483DC}
begin
end;

procedure TDecalConnectionForm.SetProject(Value: TObject); {@00747C54}
begin
end;

procedure TDecalConnectionForm.LoadPositions(AFileName: string); {@00747C88}
begin
end;

procedure TDecalConnectionForm.SavePositions(AFileName: string); {@00747D98}
begin
end;

procedure TDecalConnectionForm.RefreshListBoxPositions; {@00747EA8}
begin
end;

procedure TDecalConnectionForm.RefreshListBoxDecals; {@00747FCC}
begin
end;

function DecalConnectionForm: TDecalConnectionForm; {@00747BF0}
begin
end;

end.
