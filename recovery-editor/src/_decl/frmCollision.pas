unit frmCollision;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMap;

type
  TCollisionForm = class(TForm)
    ButtonClearWorld: TButton;
    ButtonTileCollisionTag: TButton;
    ButtonAngleCollisionTag: TButton;
    Button1: TButton;
    CheckBoxWorldView: TCheckBox;
    EditOffset: TEdit;
    LabelOffset: TLabel;
    procedure ButtonClearWorldClick(Sender: TObject);
    procedure ButtonTileCollisionTagClick(Sender: TObject);
    procedure ButtonAngleCollisionTagClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CheckBoxWorldViewClick(Sender: TObject);
    procedure EditOffsetChange(Sender: TObject);
  private
    FMap: TXMap;
  public
    property Map: TXMap read FMap write FMap;
  end;

var
  vCollisionForm: TCollisionForm;

function CollisionForm: TCollisionForm;
procedure ReleaseCollisionForm;

implementation

procedure TCollisionForm.ButtonClearWorldClick(Sender: TObject); {@0071A3C8}
begin
end;

procedure TCollisionForm.ButtonTileCollisionTagClick(Sender: TObject); {@0071A3DC}
begin
end;

procedure TCollisionForm.ButtonAngleCollisionTagClick(Sender: TObject); {@0071A42C}
begin
end;

procedure TCollisionForm.Button1Click(Sender: TObject); {@0071A464}
begin
end;

procedure TCollisionForm.CheckBoxWorldViewClick(Sender: TObject); {@0071A47C}
begin
end;

procedure TCollisionForm.EditOffsetChange(Sender: TObject); {@0071A4B0}
begin
end;

function CollisionForm: TCollisionForm; {@0071A3A4}
begin
end;

procedure ReleaseCollisionForm; {@0071A388}
begin
end;

end.
