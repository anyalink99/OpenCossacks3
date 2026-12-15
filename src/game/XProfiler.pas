unit XProfiler;

interface

uses Classes, Forms;

type
  TProfilerItem = class(TObject) // @size $60
  public
    Ticks: Int64; // @offset $08
    Depth: Integer; // @offset $10
    Name: AnsiString; // @offset $14
    Count: Cardinal; // @offset $18
    TotalTicks: Int64; // @offset $20
    MaxTicks: Int64; // @offset $28
    MinTicks: Int64; // @offset $30
    TotalTime: Double; // @offset $38
    MaxTime: Double; // @offset $40
    MinTime: Double; // @offset $48
    AvgTime: Double; // @offset $50
    Usage: Double; // @offset $58
    procedure BeginProfiler; // @addr $5F0A9C
    procedure EndProfiler; // @addr $5F0AB0
    procedure Reset; // @addr $5F0B34
    procedure Stop(Elapsed, Frequency: Int64); // @addr $5F0BA0
  end;

  TProfilerManager = class(TObject) // @size $20
  public
    Frequency: Int64; // @offset $08
    Elapsed: Int64; // @offset $10
    Items: TList; // @offset $18
    ReportForm: TForm; // @offset $1C
    constructor Create; virtual; // @addr $5F0C10 @slot $00
    destructor Destroy; override; // @addr $5F0C68
    function CreateProfiler(Name: AnsiString): TProfilerItem; // @addr $5F0CC0
    function GetProfilerByName(Name: AnsiString): TProfilerItem; // @addr $5F0D28
    procedure ShowReport; // @addr $5F0DA0
    procedure StartProfiler; // @addr $5F1210
    procedure StopProfiler; // @addr $5F1244
  end;

function ProfilerManager: TProfilerManager; // @addr $5F0A7C

implementation

uses OSWCrossPlatform, Controls, Graphics, Grids, Math, SysUtils, OSWMisc;

var
  ProfilerInstance: TProfilerManager; // @addr $9043C0

{ @routine $5F0A7C ProfilerManager }
function ProfilerManager: TProfilerManager;
begin
  if ProfilerInstance = nil then ProfilerInstance := TProfilerManager.Create;
  Result := ProfilerInstance;
end;
{ @end $5F0A7C }

{ @routine $5F0A9C TProfilerItem_BeginProfiler }
procedure TProfilerItem.BeginProfiler;
begin
  Depth := Depth + 1;
  if Depth = 1 then OSWCrossPlatform.QueryPerformanceCounter(Ticks);
end;
{ @end $5F0A9C }

{ @routine $5F0AB0 TProfilerItem_EndProfiler }
procedure TProfilerItem.EndProfiler;
var
  Current: Int64;
begin
  Depth := Depth - 1;
  if Depth = 0 then
  begin
    OSWCrossPlatform.QueryPerformanceCounter(Current);
    Inc(Count);
    Ticks := Current - Ticks;
    TotalTicks := TotalTicks + Ticks;
    if Ticks >= MaxTicks then MaxTicks := Ticks;
    if Ticks <= MinTicks then MinTicks := Ticks;
  end;
end;
{ @end $5F0AB0 }

{ @routine $5F0B34 TProfilerItem_Reset }
procedure TProfilerItem.Reset;
begin
  Count := 0;
  Ticks := 0;
  TotalTicks := 0;
  MaxTicks := 0;
  MinTicks := 0;
  Depth := 0;
  TotalTime := 0;
  MaxTime := 0;
  MinTime := 0;
  AvgTime := 0;
  Usage := 0;
end;
{ @end $5F0B34 }

{ @routine $5F0BA0 TProfilerItem_Stop }
procedure TProfilerItem.Stop(Elapsed, Frequency: Int64);
begin
  TotalTime := TotalTicks / Frequency;
  MaxTime := MaxTicks / Frequency;
  MinTime := MinTicks / Frequency;
  if Count = 0 then AvgTime := 0
  else AvgTime := TotalTicks / Count;
  AvgTime := AvgTime / Frequency;
  Usage := TotalTicks / Elapsed;
end;
{ @end $5F0BA0 }

{ @routine $5F0C10 TProfilerManager_Create }
constructor TProfilerManager.Create;
begin
  Items := TList.Create;
  if not OSWCrossPlatform.QueryPerformanceFrequency(Frequency) then Frequency := 0;
end;
{ @end $5F0C10 }

{ @routine $5F0C68 TProfilerManager_Destroy }
destructor TProfilerManager.Destroy;
begin
  while Items.Count > 0 do
  begin
    TObject(Items[Items.Count - 1]).Free;
    Items.Delete(Items.Count - 1);
  end;
  Items.Free;
  inherited Destroy;
end;
{ @end $5F0C68 }

{ @routine $5F0CC0 TProfilerManager_CreateProfiler }
function TProfilerManager.CreateProfiler(Name: AnsiString): TProfilerItem;
begin
  Result := TProfilerItem.Create;
  Result.Name := Name;
  Items.Add(Result);
end;
{ @end $5F0CC0 }

{ @routine $5F0D28 TProfilerManager_GetProfilerByName }
function TProfilerManager.GetProfilerByName(Name: AnsiString): TProfilerItem;
var
  I: Integer;
begin
  for I := Items.Count - 1 downto 0 do
  begin
    Result := TProfilerItem(Items[I]);
    if SameText(Result.Name, Name) then Exit;
  end;
  Result := nil;
end;
{ @end $5F0D28 }

{ @routine $5F0DA0 TProfilerManager_ShowReport }
procedure TProfilerManager.ShowReport;
var
  Item: TProfilerItem;
  Grid, NewGrid: TStringGrid;
  I, Row: Integer;
begin
  if ReportForm = nil then
  begin
    ReportForm := TForm.Create(nil);
    ReportForm.FormStyle := fsStayOnTop;
    NewGrid := TStringGrid.Create(ReportForm);
    NewGrid.Name := 'StringGrid';
    NewGrid.Parent := ReportForm;
    NewGrid.Align := alClient;
    NewGrid.Visible := True;
    NewGrid.ColCount := 8;
    NewGrid.Cells[0, 0] := '';
    NewGrid.Cells[1, 0] := 'name';
    NewGrid.Cells[2, 0] := 'MinTime';
    NewGrid.Cells[3, 0] := 'MaxTime';
    NewGrid.Cells[4, 0] := 'AvgTime';
    NewGrid.Cells[5, 0] := 'TotalTime';
    NewGrid.Cells[6, 0] := 'Count';
    NewGrid.Cells[7, 0] := '% Usage';
    NewGrid.Options := [goColSizing, goRowSelect, goThumbTracking] + NewGrid.Options;
    NewGrid.Color := clWindow;
    NewGrid.DefaultColWidth := 100;
    NewGrid.DefaultRowHeight := 16;
    NewGrid.ColWidths[0] := 23;
  end;
  Grid := TStringGrid(ReportForm.FindComponent('StringGrid'));
  Grid.RowCount := Max(Items.Count, 1) + 1;
  Grid.Rows[1].Clear;
  Row := 0;
  for I := 0 to Items.Count - 1 do
  begin
    Item := TProfilerItem(Items[I]);
    if Item.Count > 0 then
    begin
      Row := Row + 1;
      Grid.Cells[0, Row] := IntToStr(Row - 1);
      Grid.Cells[1, Row] := Item.Name;
      Grid.Cells[2, Row] := Format('%0.5f', [Item.MinTime]);
      Grid.Cells[3, Row] := Format('%0.5f', [Item.MaxTime]);
      Grid.Cells[4, Row] := Format('%0.5f', [Item.AvgTime]);
      Grid.Cells[5, Row] := Format('%0.5f', [Item.TotalTime]);
      Grid.Cells[6, Row] := SysUtils.IntToStr(Item.Count);
      Grid.Cells[7, Row] := Format('%0.5f%%', [Item.Usage * 100]);
    end;
  end;
  Grid.RowCount := Max(2, Row + 1);
  ReportForm.Show;
end;
{ @end $5F0DA0 }

{ @routine $5F1210 TProfilerManager_StartProfiler }
procedure TProfilerManager.StartProfiler;
var
  I: Integer;
begin
  for I := 0 to Items.Count - 1 do TProfilerItem(Items[I]).Reset;
  OSWCrossPlatform.QueryPerformanceCounter(Elapsed);
end;
{ @end $5F1210 }

{ @routine $5F1244 TProfilerManager_StopProfiler }
procedure TProfilerManager.StopProfiler;
var
  Current: Int64;
  I: Integer;
  Item: TProfilerItem;
begin
  OSWCrossPlatform.QueryPerformanceCounter(Current);
  Elapsed := Current - Elapsed;
  for I := 0 to Items.Count - 1 do
  begin
    Item := TProfilerItem(Items[I]);
    Item.Stop(Elapsed, Frequency);
  end;
  OSWCrossPlatform.QueryPerformanceCounter(Elapsed);
end;
{ @end $5F1244 }

// @unit-initialization $5F12D4
// @unit-finalization $5F12A4
initialization
end.
