unit frmBehaviours;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWScene;

type
  TFormBehaviours = class(TForm)
    ListBoxBehaviours: TListBox;
    ComboBoxBehaviours: TComboBox;
    ButtonEdit: TButton;
    ButtonDelete: TButton;
    ButtonCreate: TButton;
    procedure ListBoxBehavioursClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ButtonCreateClick(Sender: TObject);
  private
    FBehaviours: TOSWBehaviours;
    procedure SetBehaviours(const Value: TOSWBehaviours);
    function GetSelectedBehaviour: TOSWBehaviour;
    procedure SetSelectedBehaviour(const Value: TOSWBehaviour);
    procedure DoEditApply(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Behaviours: TOSWBehaviours read FBehaviours write SetBehaviours;
    property SelectedBehaviour: TOSWBehaviour read GetSelectedBehaviour write SetSelectedBehaviour;
  end;

function FormBehaviours: TFormBehaviours;
procedure ReleaseFormBehaviours;

implementation

procedure TFormBehaviours.ListBoxBehavioursClick(Sender: TObject); {@006D1478}
begin
end;

procedure TFormBehaviours.ButtonEditClick(Sender: TObject); {@006D14C0}
begin
end;

procedure TFormBehaviours.ButtonDeleteClick(Sender: TObject); {@006D155C}
begin
end;

procedure TFormBehaviours.ButtonCreateClick(Sender: TObject); {@006D1588}
begin
end;

procedure TFormBehaviours.SetBehaviours(const Value: TOSWBehaviours); {@006D0C20}
begin
end;

function TFormBehaviours.GetSelectedBehaviour: TOSWBehaviour; {@006D124C}
begin
end;

procedure TFormBehaviours.SetSelectedBehaviour(const Value: TOSWBehaviour); {@006D12A4}
begin
end;

procedure TFormBehaviours.DoEditApply(Sender: TObject); {@006D1340}
begin
end;

constructor TFormBehaviours.Create(AOwner: TComponent); {@006D0BB4}
begin
end;

destructor TFormBehaviours.Destroy; {@006D0BEC}
begin
end;

function FormBehaviours: TFormBehaviours; {@006D0B74}
begin
end;

procedure ReleaseFormBehaviours; {@006D0B98}
begin
end;

end.
