unit FRTrackBarEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls;

type
  // Track bar and edit box that show the same integer value
  TRTrackBarEdit = class(TFrame)
    TrackBar: TTrackBar;
    Edit: TEdit;
    procedure TrackBarChange(Sender: TObject);
    procedure EditChange(Sender: TObject);
  private
    procedure SetValue(const Val: Integer);
    function GetValue: Integer;
    procedure SetValueMax(const Val: Integer);
    function GetValueMax: Integer;
    procedure SetValueMin(const Val: Integer);
    function GetValueMin: Integer;
  public
    property Value: Integer read GetValue write SetValue;
    property ValueMin: Integer read GetValueMin write SetValueMin;
    property ValueMax: Integer read GetValueMax write SetValueMax;
  end;

implementation

{$R *.dfm}

procedure TRTrackBarEdit.TrackBarChange(Sender: TObject);
begin
  Edit.Text := IntToStr(TrackBar.Position);
end;

procedure TRTrackBarEdit.EditChange(Sender: TObject);
var
  I: Integer;
begin
  try
    I := StrToInt(Edit.Text);
    TrackBar.Position := I;
  except
    // unfinished input leaves the track bar unchanged
  end;
end;

procedure TRTrackBarEdit.SetValue(const Val: Integer);
begin
  TrackBar.Position := Val;
end;

function TRTrackBarEdit.GetValue: Integer;
begin
  Result := TrackBar.Position;
end;

procedure TRTrackBarEdit.SetValueMax(const Val: Integer);
begin
  TrackBar.Max := Val;
end;

function TRTrackBarEdit.GetValueMax: Integer;
begin
  Result := TrackBar.Max;
end;

procedure TRTrackBarEdit.SetValueMin(const Val: Integer);
begin
  TrackBar.Min := Val;
end;

function TRTrackBarEdit.GetValueMin: Integer;
begin
  Result := TrackBar.Min;
end;

end.
