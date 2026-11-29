unit GB008CD5F0_P7;
{$G+}
interface
uses SysUtils, Classes, GC008CD5F0_P7;
type
  { XFrmTools helper class: float values shown in edit controls }
  TC008C1F08 = class(TObject)
    class function dep_008C1F60(O: TObject; Def: Double): Double;
    class procedure dep_008C2440(O: TObject; const Fmt: string; X: Double);
  end;

  { ComCtrls.TTrackBar, the fields this form reads }
  TTrackBar = class(TComponent)
  private
    FUnknown30: array[$30..$21B] of Byte;
    FMin: Integer;
    FMax: Integer;
    FFrequency: Integer;
    FPosition: Integer;
    FUnknown22C: array[$22C..$237] of Byte;
    FOnChange: TNotifyEvent;
    procedure SetPosition(Value: Integer);
  public
    property Min: Integer read FMin;
    property Max: Integer read FMax;
    property Position: Integer read FPosition write SetPosition;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TFormDbgCtrl = class(TComponent)
  published
    procedure TrackBarDbgFloatChange(Sender: TObject);
    procedure EditgDbgFloatChange(Sender: TObject);
  end;

function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A6A5C(X: Single): Integer;

implementation

procedure TTrackBar.SetPosition(Value: Integer);
begin
  FPosition := Value;
end;

function dep_004A6A5C(X: Single): Integer;
begin
  Result := 0;
end;

class function TC008C1F08.dep_008C1F60(O: TObject; Def: Double): Double;
begin
  Result := Def;
end;

class procedure TC008C1F08.dep_008C2440(O: TObject; const Fmt: string; X: Double);
begin
end;

function dep_004A2B6C(A, B, T: Single): Single;
begin
  Result := A;
end;

{ The track bar of debug float N moved: map its position into [Min, Max] of the
  range edits, show the value and store it into gDbgFloatN. }
procedure TFormDbgCtrl.TrackBarDbgFloatChange(Sender: TObject);
var
  S: string;
  Lo, Hi, F, V: Single;
begin
  S := IntToStr(TComponent(Sender).Tag);
  Lo := TC008C1F08.dep_008C1F60(FindComponent('EditgDbgFloat' + S + 'Min'), 0);
  Hi := TC008C1F08.dep_008C1F60(FindComponent('EditgDbgFloat' + S + 'Max'), Lo + 1);
  F := TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Position /
    (TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Max - TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Min);
  V := dep_004A2B6C(Lo, Hi, F);
  TC008C1F08.dep_008C2440(FindComponent('EditgDbgFloat' + S), '%0.4f', V);
  case TComponent(Sender).Tag of
    0: dep_009059F0 := V;
    1: dep_009059F4 := V;
    2: dep_009059F8 := V;
    3: dep_009059FC := V;
    4: dep_00905A00 := V;
    5: dep_00905A04 := V;
    6: dep_00905A08 := V;
    7: dep_00905A0C := V;
  end;
end;

{ The value edit of debug float N changed: read it, move the track bar to the
  matching position without re-entering its OnChange, and store gDbgFloatN. }
procedure TFormDbgCtrl.EditgDbgFloatChange(Sender: TObject);
var
  S: string;
  Lo, Hi, F, V: Single;
begin
  S := IntToStr(TComponent(Sender).Tag);
  Lo := TC008C1F08.dep_008C1F60(FindComponent('EditgDbgFloat' + S + 'Min'), 0);
  Hi := TC008C1F08.dep_008C1F60(FindComponent('EditgDbgFloat' + S + 'Max'), Lo + 1);
  V := TC008C1F08.dep_008C1F60(FindComponent('EditgDbgFloat' + S), Lo);
  F := V / (Hi - Lo);
  TTrackBar(FindComponent('TrackBarDbgFloat' + S)).OnChange := nil;
  TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Position :=
    dep_004A6A5C((TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Max - TTrackBar(FindComponent('TrackBarDbgFloat' + S)).Min) * F);
  TTrackBar(FindComponent('TrackBarDbgFloat' + S)).OnChange := TrackBarDbgFloatChange;
  case TComponent(Sender).Tag of
    0: dep_009059F0 := V;
    1: dep_009059F4 := V;
    2: dep_009059F8 := V;
    3: dep_009059FC := V;
    4: dep_00905A00 := V;
    5: dep_00905A04 := V;
    6: dep_00905A08 := V;
    7: dep_00905A0C := V;
  end;
end;

end.
