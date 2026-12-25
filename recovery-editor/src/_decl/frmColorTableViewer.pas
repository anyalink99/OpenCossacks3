unit frmColorTableViewer;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Grids, XColorTable;

type
  TFormColorTableViewer = class(TForm)
    StringGrid: TStringGrid;
    procedure StringGridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure StringGridDblClick(Sender: TObject);
    procedure StringGridClick(Sender: TObject);
  private
    FColorTableInterface: TXColorTableInterface;
    FSelectedTable: Integer;
    FFormParent: TForm;
    procedure SetColorTableInterface(Value: TXColorTableInterface);
  published
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write SetColorTableInterface;
    property FormParent: TForm read FFormParent write FFormParent;
  end;

function FormColorTableViewer: TFormColorTableViewer;

implementation

procedure TFormColorTableViewer.StringGridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState); {@006E58D0}
begin
end;

procedure TFormColorTableViewer.StringGridDblClick(Sender: TObject); {@006E5EEC}
begin
end;

procedure TFormColorTableViewer.StringGridClick(Sender: TObject); {@006E6154}
begin
end;

procedure TFormColorTableViewer.SetColorTableInterface(Value: TXColorTableInterface); {@006E5674}
begin
end;

function FormColorTableViewer: TFormColorTableViewer; {@006E5624}
begin
end;

end.
