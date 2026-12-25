unit FVectorEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, ExtCtrls;

type
  TVectorEditorForm = class(TForm)
    EDx: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    EDy: TEdit;
    EDz: TEdit;
    BBok: TBitBtn;
    BBcancel: TBitBtn;
    SpeedButton1: TSpeedButton;
    SBmX: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SBmY: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SBmZ: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SBUnit: TSpeedButton;
    SpeedButton: TSpeedButton;
    Bevel1: TBevel;
    SBInvert: TSpeedButton;
    procedure TBxClick(Sender: TObject);
    procedure TByClick(Sender: TObject);
    procedure TBzClick(Sender: TObject);
    procedure TBnullClick(Sender: TObject);
    procedure EDxChange(Sender: TObject);
    procedure EDyChange(Sender: TObject);
    procedure EDzChange(Sender: TObject);
    procedure SBmXClick(Sender: TObject);
    procedure SBmYClick(Sender: TObject);
    procedure SBmZClick(Sender: TObject);
    procedure SBUnitClick(Sender: TObject);
    procedure SpeedButtonClick(Sender: TObject);
    procedure SBInvertClick(Sender: TObject);
    procedure EDxKeyPress(Sender: TObject; var Key: Char);
  private
    FX: Single;
    FY: Single;
    FZ: Single;
    FModified: Boolean;
    procedure TestInput(Edit: TEdit; var Dest: Single);
  public
    function Execute(var X, Y, Z: Single): Boolean;
    property Modified: Boolean read FModified;
  end;

function VectorEditorForm: TVectorEditorForm;
procedure ReleaseVectorEditorForm;

implementation

procedure TVectorEditorForm.TBxClick(Sender: TObject); {@006174CC}
begin
end;

procedure TVectorEditorForm.TByClick(Sender: TObject); {@00617520}
begin
end;

procedure TVectorEditorForm.TBzClick(Sender: TObject); {@00617574}
begin
end;

procedure TVectorEditorForm.TBnullClick(Sender: TObject); {@006175C8}
begin
end;

procedure TVectorEditorForm.EDxChange(Sender: TObject); {@00617610}
begin
end;

procedure TVectorEditorForm.EDyChange(Sender: TObject); {@00617624}
begin
end;

procedure TVectorEditorForm.EDzChange(Sender: TObject); {@00617638}
begin
end;

procedure TVectorEditorForm.SBmXClick(Sender: TObject); {@0061764C}
begin
end;

procedure TVectorEditorForm.SBmYClick(Sender: TObject); {@006176A0}
begin
end;

procedure TVectorEditorForm.SBmZClick(Sender: TObject); {@006176F4}
begin
end;

procedure TVectorEditorForm.SBUnitClick(Sender: TObject); {@00617748}
begin
end;

procedure TVectorEditorForm.SpeedButtonClick(Sender: TObject); {@00617790}
begin
end;

procedure TVectorEditorForm.SBInvertClick(Sender: TObject); {@006178F4}
begin
end;

procedure TVectorEditorForm.EDxKeyPress(Sender: TObject; var Key: Char); {@00617A2C}
begin
end;

procedure TVectorEditorForm.TestInput(Edit: TEdit; var Dest: Single); {@00617424}
begin
end;

function TVectorEditorForm.Execute(var X, Y, Z: Single): Boolean; {@00617314}
begin
end;

function VectorEditorForm: TVectorEditorForm; {@006172D4}
begin
end;

procedure ReleaseVectorEditorForm; {@006172F8}
begin
end;

end.
