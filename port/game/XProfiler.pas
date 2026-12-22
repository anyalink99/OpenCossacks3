unit XProfiler;
{$I oc3.inc}

{ Script code profiler of the game (native unit XProfiler): named timers based on the performance counter, the
  per-frame statistics and a stay-on-top grid window that lists them (debug menu "Show Profiler", script functions
  of XDScriptEditor). Written from the disassembly of decomp/game-g/cossacks.exe, checked against this
  repository's decomp/ recovery. }

interface

uses
  Classes, SysUtils, Math, Controls, Graphics, Forms, Grids, OSWCrossPlatform;

type
  { native VMT 0x5F09F8, InstanceSize $60: one named timer }
  TProfilerItem = class(TObject)
  public
    FField04: LongInt;                           { 04 }
    FStart: Int64;                               { 08 start counter, then the last elapsed ticks }
    FDepth: Integer;                             { 10 nesting of Start/Stop }
    FName: AnsiString;                           { 14 }
    FCount: Cardinal;                            { 18 }
    FTotal: Int64;                               { 20 }
    FMax: Int64;                                 { 28 }
    FMin: Int64;                                 { 30 }
    FTotalTime: Double;                          { 38 }
    FMaxTime: Double;                            { 40 }
    FMinTime: Double;                            { 48 }
    FAvgTime: Double;                            { 50 }
    FUsage: Double;                              { 58 }
  end;

  { native VMT 0x5F0A64, InstanceSize $20 }
  TProfilerManager = class(TObject)
  public
    FField04: LongInt;                           { 04 }
    FFrequency: Int64;                           { 08 }
    FStartTime: Int64;                           { 10 }
    FItems: TList;                               { 18 TProfilerItem }
    FForm: TForm;                                { 1C }
    constructor Create; virtual;                 { 0x5F0C10 }
    destructor Destroy; override;                { 0x5F0C68 }
  end;

var
  G009043C0: TProfilerManager;

function Sub_005F0A7C: TProfilerManager;                                  { the manager (created on demand) }
procedure Sub_005F0A9C(Item: TObject);                                    { start }
procedure Sub_005F0AB0(Item: TObject);                                    { stop }
procedure Sub_005F0B34(Item: TObject);                                    { reset }
procedure Sub_005F0BA0(Item: TObject; Elapsed, Frequency: Int64);         { compute the times }
function Sub_005F0CC0(Manager: TProfilerManager; const Name: AnsiString): TProfilerItem;   { add }
function Sub_005F0D28(Manager: TProfilerManager; const Name: AnsiString): TProfilerItem;   { find }
procedure Sub_005F0DA0(Manager: TProfilerManager);                        { show the window }
procedure Sub_005F1210(Manager: TProfilerManager);                        { reset all }
procedure Sub_005F1244(Manager: TProfilerManager);                        { update all }

implementation

uses
  D7FloatStr;

constructor TProfilerManager.Create;
begin
  FItems := TList.Create;
  if not Sub_00891638(FFrequency) then
    FFrequency := 0;
end;

destructor TProfilerManager.Destroy;
begin
  while FItems.Count > 0 do
  begin
    TObject(FItems[FItems.Count - 1]).Free;
    FItems.Delete(FItems.Count - 1);
  end;
  FItems.Free;
  inherited Destroy;
end;

function Sub_005F0A7C: TProfilerManager;
begin
  if G009043C0 = nil then
    G009043C0 := TProfilerManager.Create;
  Result := G009043C0;
end;

procedure Sub_005F0A9C(Item: TObject);
var
  P: TProfilerItem;
begin
  P := TProfilerItem(Item);
  Inc(P.FDepth);
  if P.FDepth = 1 then
    Sub_00891630(P.FStart);
end;

procedure Sub_005F0AB0(Item: TObject);
var
  P: TProfilerItem;
  T: Int64;
begin
  P := TProfilerItem(Item);
  Dec(P.FDepth);
  if P.FDepth = 0 then
  begin
    Sub_00891630(T);
    Inc(P.FCount);
    P.FStart := T - P.FStart;
    P.FTotal := P.FTotal + P.FStart;
    if P.FStart >= P.FMax then P.FMax := P.FStart;
    if P.FStart <= P.FMin then P.FMin := P.FStart;
  end;
end;

procedure Sub_005F0B34(Item: TObject);
var
  P: TProfilerItem;
begin
  P := TProfilerItem(Item);
  P.FCount := 0;
  P.FStart := 0;
  P.FTotal := 0;
  P.FMax := 0;
  P.FMin := 0;
  P.FDepth := 0;
  P.FTotalTime := 0;
  P.FMaxTime := 0;
  P.FMinTime := 0;
  P.FAvgTime := 0;
  P.FUsage := 0;
end;

procedure Sub_005F0BA0(Item: TObject; Elapsed, Frequency: Int64);
var
  P: TProfilerItem;
begin
  P := TProfilerItem(Item);
  P.FTotalTime := P.FTotal / Frequency;
  P.FMaxTime := P.FMax / Frequency;
  P.FMinTime := P.FMin / Frequency;
  if P.FCount = 0 then
    P.FAvgTime := 0
  else
    P.FAvgTime := P.FTotal / Int64(P.FCount);
  P.FAvgTime := P.FAvgTime / Frequency;
  P.FUsage := P.FTotal / Elapsed;
end;

function Sub_005F0CC0(Manager: TProfilerManager; const Name: AnsiString): TProfilerItem;
begin
  Result := TProfilerItem.Create;
  Result.FName := Name;
  Manager.FItems.Add(Result);
end;

function Sub_005F0D28(Manager: TProfilerManager; const Name: AnsiString): TProfilerItem;
var
  I: Integer;
begin
  for I := Manager.FItems.Count - 1 downto 0 do
  begin
    Result := TProfilerItem(Manager.FItems[I]);
    if SameText(Result.FName, Name) then Exit;
  end;
  Result := nil;
end;

procedure Sub_005F0DA0(Manager: TProfilerManager);
var
  G: TStringGrid;
  N, I: Integer;
  P: TProfilerItem;
begin
  if Manager.FForm = nil then
  begin
    Manager.FForm := TForm.CreateNew(nil);
    Manager.FForm.FormStyle := fsStayOnTop;
    G := TStringGrid.Create(Manager.FForm);
    G.Name := 'StringGrid';
    G.Parent := Manager.FForm;
    G.Align := alClient;
    G.Visible := True;
    G.ColCount := 8;
    G.Cells[0, 0] := '';
    G.Cells[1, 0] := 'name';
    G.Cells[2, 0] := 'MinTime';
    G.Cells[3, 0] := 'MaxTime';
    G.Cells[4, 0] := 'AvgTime';
    G.Cells[5, 0] := 'TotalTime';
    G.Cells[6, 0] := 'Count';
    G.Cells[7, 0] := '% Usage';
    G.Options := G.Options + [goColSizing, goRowSelect, goThumbTracking];
    G.Color := clWindow;
    G.DefaultColWidth := 100;
    G.DefaultRowHeight := 16;
    G.ColWidths[0] := 23;
  end;
  G := TStringGrid(Manager.FForm.FindComponent('StringGrid'));
  G.RowCount := Max(Manager.FItems.Count, 1) + 1;
  G.Rows[1].Clear;
  N := 0;
  for I := 0 to Manager.FItems.Count - 1 do
  begin
    P := TProfilerItem(Manager.FItems[I]);
    if P.FCount > 0 then
    begin
      Inc(N);
      G.Cells[0, N] := IntToStr(N - 1);
      G.Cells[1, N] := P.FName;
      G.Cells[2, N] := D7Format('%0.5f', [P.FMinTime]);
      G.Cells[3, N] := D7Format('%0.5f', [P.FMaxTime]);
      G.Cells[4, N] := D7Format('%0.5f', [P.FAvgTime]);
      G.Cells[5, N] := D7Format('%0.5f', [P.FTotalTime]);
      G.Cells[6, N] := IntToStr(Int64(P.FCount));
      G.Cells[7, N] := D7Format('%0.5f%%', [P.FUsage * 100]);
    end;
  end;
  G.RowCount := Max(2, N + 1);
  Manager.FForm.Show;
end;

procedure Sub_005F1210(Manager: TProfilerManager);
var
  I: Integer;
begin
  for I := 0 to Manager.FItems.Count - 1 do
    Sub_005F0B34(TProfilerItem(Manager.FItems[I]));
  Sub_00891630(Manager.FStartTime);
end;

procedure Sub_005F1244(Manager: TProfilerManager);
var
  T: Int64;
  I: Integer;
begin
  Sub_00891630(T);
  Manager.FStartTime := T - Manager.FStartTime;
  for I := 0 to Manager.FItems.Count - 1 do
    Sub_005F0BA0(TProfilerItem(Manager.FItems[I]), Manager.FStartTime, Manager.FFrequency);
  Sub_00891630(Manager.FStartTime);
end;

end.
