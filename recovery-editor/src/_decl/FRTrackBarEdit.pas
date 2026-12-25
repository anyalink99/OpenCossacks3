unit FRTrackBarEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TRTrackBarEdit.TrackBarChange(Sender: TObject); {@006184D0}
begin
end;

procedure TRTrackBarEdit.EditChange(Sender: TObject); {@0061852C}
begin
end;

procedure TRTrackBarEdit.SetValue(const Val: Integer); {@006185AC}
begin
end;

function TRTrackBarEdit.GetValue: Integer; {@006185B8}
begin
end;

procedure TRTrackBarEdit.SetValueMax(const Val: Integer); {@-8E16EC0}
begin
end;

function TRTrackBarEdit.GetValueMax: Integer; {@006185C8}
begin
end;

procedure TRTrackBarEdit.SetValueMin(const Val: Integer); {@006185F8}
begin
end;

function TRTrackBarEdit.GetValueMin: Integer; {@-8E16EF0}
begin
end;

end.
