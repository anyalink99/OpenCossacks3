unit FastMMUsageTracker;

{ Shows the state of the memory manager, a map of the address space, a dump of the virtual memory and general
  information about the system and the process. }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Grids, Buttons,
  ComCtrls, Menus, FastMM4;

type
  { TChunkStatus, extended with the modules }
  TChunkStatusEx = (csExUnallocated, csExAllocated, csExReserved, csExSysAllocated, csExSysReserved, csExSysExe,
    csExSysDLL);
  TMemoryMapEx = array[0..65535] of TChunkStatusEx;

  TfFastMMUsageTracker = class(TForm)
    tTimer: TTimer;
    bClose: TBitBtn;
    bUpdate: TBitBtn;
    ChkAutoUpdate: TCheckBox;
    smVMDump: TPopupMenu;
    smMM4Allocation: TPopupMenu;
    smGeneralInformation: TPopupMenu;
    miVMDumpCopyAlltoClipboard: TMenuItem;
    miGeneralInformationCopyAlltoClipboard: TMenuItem;
    siMM4AllocationCopyAlltoClipboard: TMenuItem;
    pcUsageTracker: TPageControl;
    tsAllocation: TTabSheet;
    tsVMGraph: TTabSheet;
    tsVMDump: TTabSheet;
    tsGeneralInformation: TTabSheet;
    mVMStatistics: TMemo;
    sgVMDump: TStringGrid;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    eAddress: TEdit;
    eState: TEdit;
    eDLLName: TEdit;
    ChkSmallGraph: TCheckBox;
    sgBlockStatistics: TStringGrid;
    dgMemoryMap: TDrawGrid;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tTimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bCloseClick(Sender: TObject);
    procedure dgMemoryMapDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure dgMemoryMapSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure bUpdateClick(Sender: TObject);
    procedure ChkAutoUpdateClick(Sender: TObject);
    procedure ChkSmallGraphClick(Sender: TObject);
    procedure sgVMDumpMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure sgVMDumpMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure sgVMDumpDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure miVMDumpCopyAlltoClipboardClick(Sender: TObject);
    procedure miGeneralInformationCopyAlltoClipboardClick(Sender: TObject);
    procedure siMM4AllocationCopyAlltoClipboardClick(Sender: TObject);
    procedure sgBlockStatisticsDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
  private
    FMemoryManagerState: TMemoryManagerState;
    FPriorMemoryManagerState: TMemoryManagerState;
    FMemoryMapEx: TMemoryMapEx;
    { Number of 64 KB chunks in the address space of the process }
    FChunkCount: Integer;
    { The header cell where the left mouse button went down }
    FMouseDownCell: TGridCoord;
    procedure SortGrid(AGrid: TStringGrid; ANumeric: Boolean; AColumn: Integer; AAscending: Boolean);
    procedure HeaderClicked(AGrid: TStringGrid; const ACell: TGridCoord);
    procedure UpdateGraphMetrics;
    procedure RefreshSnapshot;
  end;

function ShowFastMMUsageTracker: TfFastMMUsageTracker;

implementation

uses
  Clipbrd, PsAPI;

{$R *.dfm}

const
  SystemBasicInformation = 0;

type
  TMemoryStatusEx = packed record
    dwLength: DWORD;
    dwMemoryLoad: DWORD;
    ullTotalPhys: Int64;
    ullAvailPhys: Int64;
    ullTotalPageFile: Int64;
    ullAvailPageFile: Int64;
    ullTotalVirtual: Int64;
    ullAvailVirtual: Int64;
    ullAvailExtendedVirtual: Int64;
  end;

  TSystemBasicInformation = packed record
    dwUnknown1: DWORD;
    uKeMaximumIncrement: ULONG;
    uPageSize: ULONG;
    uMmNumberOfPhysicalPages: ULONG;
    uMmLowestPhysicalPage: ULONG;
    uMmHighestPhysicalPage: ULONG;
    uAllocationGranularity: ULONG;
    pLowestUserAddress: Pointer;
    pMmHighestUserAddress: Pointer;
    uKeActiveProcessors: ULONG;
    bKeNumberProcessors: Byte;
    bUnknown2: Byte;
    wUnknown3: Word;
  end;

  { Gives access to InvalidateCell }
  TStringGridAccess = class(TStringGrid);

var
  GlobalMemoryStatusEx: function(var ABuffer: TMemoryStatusEx): BOOL; stdcall = nil;
  NtQuerySystemInformation: function(AInformationClass: DWORD; ASystemInformation: Pointer;
    ASystemInformationLength: DWORD; AReturnLength: PDWORD): DWORD; stdcall = nil;

function ShowFastMMUsageTracker: TfFastMMUsageTracker;
begin
  Application.CreateForm(TfFastMMUsageTracker, Result);
  if Assigned(Result) then
  begin
    Result.RefreshSnapshot;
    Result.Show;
  end;
end;

function CardinalToStringFormatted(ACardinal: Cardinal): string;
begin
  Result := FormatFloat('#,##0', ACardinal);
end;

function CardinalToKStringFormatted(ACardinal: Cardinal): string;
begin
  Result := FormatFloat('#,##0', ACardinal div 1024) + 'K';
end;

function Int64ToKStringFormatted(AInt64: Int64): string;
begin
  Result := FormatFloat('#,##0', AInt64 div 1024) + 'K';
end;

procedure CopyGridContentsToClipboard(AGrid: TStringGrid);
var
  Row, Col: Integer;
  S: string;
begin
  S := '';
  for Row := 0 to AGrid.RowCount - 1 do
  begin
    for Col := 0 to AGrid.ColCount - 1 do
    begin
      S := S + AGrid.Cells[Col, Row];
      if Col < AGrid.ColCount - 1 then
        S := S + #9;
    end;
    if Row < AGrid.RowCount - 1 then
      S := S + #13#10;
  end;
  Clipboard.SetTextBuf(PChar(S));
end;

procedure TfFastMMUsageTracker.FormCreate(Sender: TObject);
var
  SystemInfo: TSystemInfo;
begin
  pcUsageTracker.ActivePage := tsAllocation;
  GetSystemInfo(SystemInfo);
  if (Cardinal(SystemInfo.lpMaximumApplicationAddress) and $80000000) = 0 then
    FChunkCount := 32768
  else
    FChunkCount := 65536;
  UpdateGraphMetrics;
  with sgBlockStatistics do
  begin
    Cells[0, 0] := 'Block Size';
    Cells[1, 0] := '# Live Pointers';
    Cells[2, 0] := 'Live Size';
    Cells[3, 0] := 'Used Space';
    Cells[4, 0] := 'Efficiency';
  end;
  with sgVMDump do
  begin
    Cells[0, 0] := 'VM Block';
    Cells[1, 0] := 'Size';
    Cells[2, 0] := 'Type';
    Cells[3, 0] := 'State';
    Cells[4, 0] := 'EXE/DLL';
  end;
end;

procedure TfFastMMUsageTracker.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

function CompareNumbers(const S1, S2: string): Integer;
var
  N1, N2: Integer;
begin
  N1 := StrToInt(S1);
  N2 := StrToInt(S2);
  if N1 = N2 then
    Result := 0
  else if N1 > N2 then
    Result := 1
  else
    Result := -1;
end;

procedure TfFastMMUsageTracker.SortGrid(AGrid: TStringGrid; ANumeric: Boolean; AColumn: Integer; AAscending: Boolean);

  procedure ExchangeRows(Row1, Row2: Integer);
  var
    Col: Integer;
  begin
    for Col := 0 to AGrid.ColCount - 1 do
      AGrid.Cols[Col].Exchange(Row1, Row2);
  end;

  procedure SortNumbers(L, R: Integer);
  var
    I, J: Integer;
    P: string;
  begin
    repeat
      I := L;
      J := R;
      P := AGrid.Cells[AColumn, (L + R) shr 1];
      repeat
        while CompareNumbers(AGrid.Cells[AColumn, I], P) < 0 do
          Inc(I);
        while CompareNumbers(AGrid.Cells[AColumn, J], P) > 0 do
          Dec(J);
        if I <= J then
        begin
          if I <> J then
            ExchangeRows(I, J);
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if L < J then
        SortNumbers(L, J);
      L := I;
    until I >= R;
  end;

  procedure SortStrings(L, R: Integer);
  var
    I, J: Integer;
    P: string;
  begin
    repeat
      I := L;
      J := R;
      P := AGrid.Cells[AColumn, (L + R) shr 1];
      repeat
        while CompareText(AGrid.Cells[AColumn, I], P) < 0 do
          Inc(I);
        while CompareText(AGrid.Cells[AColumn, J], P) > 0 do
          Dec(J);
        if I <= J then
        begin
          if I <> J then
            ExchangeRows(I, J);
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if L < J then
        SortStrings(L, J);
      L := I;
    until I >= R;
  end;

  procedure InvertRows;
  var
    I, J: Integer;
  begin
    I := AGrid.FixedRows;
    J := AGrid.RowCount - 1;
    while I < J do
    begin
      ExchangeRows(I, J);
      Inc(I);
      Dec(J);
    end;
  end;

begin
  Screen.Cursor := crHourGlass;
  AGrid.Perform(WM_SETREDRAW, 0, 0);
  try
    if ANumeric then
      SortNumbers(AGrid.FixedRows, AGrid.RowCount - 1)
    else
      SortStrings(AGrid.FixedRows, AGrid.RowCount - 1);
    if not AAscending then
      InvertRows;
  finally
    AGrid.Perform(WM_SETREDRAW, 1, 0);
    AGrid.Refresh;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfFastMMUsageTracker.HeaderClicked(AGrid: TStringGrid; const ACell: TGridCoord);
var
  I: Integer;
  Numeric: Boolean;
begin
  for I := AGrid.FixedCols to AGrid.ColCount - 1 do
    if (AGrid.Objects[I, 0] <> nil) and (I <> ACell.X) then
    begin
      AGrid.Objects[I, 0] := nil;
      TStringGridAccess(AGrid).InvalidateCell(I, 0);
    end;
  if ACell.X = 1 then
    Numeric := True
  else
    Numeric := False;
  if Integer(AGrid.Objects[ACell.X, ACell.Y]) = 1 then
  begin
    SortGrid(AGrid, Numeric, ACell.X, False);
    AGrid.Objects[ACell.X, 0] := Pointer(-1);
  end
  else
  begin
    SortGrid(AGrid, Numeric, ACell.X, True);
    AGrid.Objects[ACell.X, 0] := Pointer(1);
  end;
  TStringGridAccess(AGrid).InvalidateCell(ACell.X, ACell.Y);
end;

procedure TfFastMMUsageTracker.UpdateGraphMetrics;
begin
  if ChkSmallGraph.Checked then
  begin
    dgMemoryMap.DefaultColWidth := 4;
    dgMemoryMap.ColCount := 128;
  end
  else
  begin
    dgMemoryMap.DefaultColWidth := 8;
    dgMemoryMap.ColCount := 64;
  end;
  dgMemoryMap.DefaultRowHeight := dgMemoryMap.DefaultColWidth;
  dgMemoryMap.RowCount := FChunkCount div dgMemoryMap.ColCount;
end;

procedure TfFastMMUsageTracker.RefreshSnapshot;
var
  TotalCommit, TotalReserve: Cardinal;
  FreeBlocks: TList;
  TotalFree: Cardinal;
  TotalBlocks, PriorTotalBlocks: Cardinal;
  Allocated, PriorAllocated: Cardinal;
  TotalAllocated, PriorTotalAllocated: Cardinal;
  TotalReserved, PriorTotalReserved: Cardinal;
  SaveCursor: TCursor;

  { Tells the modules from the other memory that the memory manager did not allocate }
  procedure FindModules(var AMemoryMap: TMemoryMapEx);
  var
    Chunk, LastChunk, I: Integer;
    Info: TMemoryBasicInformation;
    FileName: array[0..MAX_PATH] of Char;
    Status: TChunkStatusEx;
  begin
    Chunk := 0;
    repeat
      if AMemoryMap[Chunk] = csExSysAllocated then
      begin
        VirtualQuery(Pointer(Chunk shl 16), Info, SizeOf(Info));
        if Info.State = MEM_COMMIT then
        begin
          if GetModuleFileName(Cardinal(Info.AllocationBase), FileName, MAX_PATH) <> 0 then
          begin
            if Cardinal(Info.AllocationBase) = SysInit.HInstance then
              Status := csExSysExe
            else
              Status := csExSysDLL;
          end
          else
            Status := csExSysAllocated;
          if Info.RegionSize > 65536 then
          begin
            LastChunk := (Cardinal(Info.BaseAddress) + Info.RegionSize) shr 16;
            for I := Chunk to LastChunk do
              AMemoryMap[I] := Status;
            Chunk := LastChunk;
          end
          else
            AMemoryMap[Chunk] := Status;
        end;
      end;
      Inc(Chunk);
    until Chunk >= FChunkCount;
  end;

  procedure UpdateVMDump;
  var
    Info: TMemoryBasicInformation;
    FileName: array[0..MAX_PATH] of Char;
    Address: Cardinal;
    RowIndex, Size: Integer;
  begin
    Address := 0;
    Size := VirtualQuery(Pointer(Address), Info, SizeOf(Info));
    RowIndex := 1;
    if Size = SizeOf(Info) then
    repeat
      with sgVMDump do
      begin
        Cells[0, RowIndex] := IntToHex(Integer(Info.BaseAddress), 8);
        Cells[1, RowIndex] := IntToStr(Info.RegionSize);
        Cells[3, RowIndex] := IntToHex(Integer(Info.Protect), 8);
        case Info.State of
          MEM_COMMIT:
            begin
              Inc(TotalCommit, Info.RegionSize);
              if GetModuleFileName(Cardinal(Info.AllocationBase), FileName, MAX_PATH) <> 0 then
              begin
                if Cardinal(Info.AllocationBase) = SysInit.HInstance then
                  Cells[2, RowIndex] := 'Exe'
                else
                  Cells[2, RowIndex] := 'DLL';
                Cells[4, RowIndex] := ExtractFileName(FileName);
              end
              else
              begin
                Cells[4, RowIndex] := '';
                Cells[2, RowIndex] := 'Commited';
              end;
            end;
          MEM_RESERVE:
            begin
              Inc(TotalReserve, Info.RegionSize);
              Cells[2, RowIndex] := 'Reserved';
              Cells[4, RowIndex] := '';
            end;
          MEM_FREE:
            begin
              FreeBlocks.Add(Pointer(Info.RegionSize));
              Inc(TotalFree, Info.RegionSize);
              Cells[2, RowIndex] := 'Free';
              Cells[4, RowIndex] := '';
            end;
        end;
      end;
      Inc(Address, Info.RegionSize);
      Size := VirtualQuery(Pointer(Address), Info, SizeOf(Info));
      Inc(RowIndex);
    until Size <> SizeOf(Info);
    sgVMDump.RowCount := RowIndex;
  end;

  procedure UpdateBlockStatistics;

    procedure SetValue(ACol, ARow, AValue, APriorValue: Integer);
    var
      S: string;
    begin
      S := IntToStr(AValue);
      if AValue > APriorValue then
        S := S + ' (+' + IntToStr(AValue - APriorValue) + ')'
      else if AValue < APriorValue then
        S := S + ' (-' + IntToStr(APriorValue - AValue) + ')';
      sgBlockStatistics.Cells[ACol, ARow] := S;
      sgBlockStatistics.Objects[ACol, ARow] := Pointer(AValue - APriorValue);
    end;

  type
    { TSmallBlockTypeState with other field names, to use both states in one with statement }
    TPriorSmallBlockTypeState = packed record
      PriorInternalBlockSize: Cardinal;
      PriorUseableBlockSize: Cardinal;
      PriorAllocatedBlockCount: Cardinal;
      PriorReservedAddressSpace: Cardinal;
    end;
  var
    I: Integer;
  begin
    I := Length(FMemoryManagerState.SmallBlockTypeStates);
    sgBlockStatistics.RowCount := I + 4;
    sgBlockStatistics.Cells[0, I + 1] := 'Medium Blocks';
    sgBlockStatistics.Cells[0, I + 2] := 'Large Blocks';
    sgBlockStatistics.Cells[0, I + 3] := 'Overall';
    for I := 0 to High(FMemoryManagerState.SmallBlockTypeStates) do
      sgBlockStatistics.Cells[0, I + 1] := IntToStr(FMemoryManagerState.SmallBlockTypeStates[I].InternalBlockSize) +
        '(' + IntToStr(FMemoryManagerState.SmallBlockTypeStates[I].UseableBlockSize) + ')';

    for I := 0 to High(FMemoryManagerState.SmallBlockTypeStates) do
    begin
      with TPriorSmallBlockTypeState(FPriorMemoryManagerState.SmallBlockTypeStates[I]),
        FMemoryManagerState.SmallBlockTypeStates[I] do
      begin
        SetValue(1, I + 1, AllocatedBlockCount, PriorAllocatedBlockCount);
        Inc(TotalBlocks, AllocatedBlockCount);
        Inc(PriorTotalBlocks, PriorAllocatedBlockCount);
        Allocated := AllocatedBlockCount * UseableBlockSize;
        PriorAllocated := PriorAllocatedBlockCount * PriorUseableBlockSize;
        SetValue(2, I + 1, Allocated, PriorAllocated);
        Inc(TotalAllocated, Allocated);
        Inc(PriorTotalAllocated, PriorAllocated);
        SetValue(3, I + 1, ReservedAddressSpace, PriorReservedAddressSpace);
        Inc(TotalReserved, ReservedAddressSpace);
        Inc(PriorTotalReserved, PriorReservedAddressSpace);
        if ReservedAddressSpace > 0 then
          sgBlockStatistics.Cells[4, I + 1] := FormatFloat('0.##%', Allocated / ReservedAddressSpace * 100)
        else
          sgBlockStatistics.Cells[4, I + 1] := 'N/A';
      end;
    end;

    I := Length(FMemoryManagerState.SmallBlockTypeStates) + 1;
    SetValue(1, I, FMemoryManagerState.AllocatedMediumBlockCount, FPriorMemoryManagerState.AllocatedMediumBlockCount);
    Inc(TotalBlocks, FMemoryManagerState.AllocatedMediumBlockCount);
    Inc(PriorTotalBlocks, FPriorMemoryManagerState.AllocatedMediumBlockCount);
    SetValue(2, I, FMemoryManagerState.TotalAllocatedMediumBlockSize,
      FPriorMemoryManagerState.TotalAllocatedMediumBlockSize);
    Inc(TotalAllocated, FMemoryManagerState.TotalAllocatedMediumBlockSize);
    Inc(PriorTotalAllocated, FPriorMemoryManagerState.TotalAllocatedMediumBlockSize);
    SetValue(3, I, FMemoryManagerState.ReservedMediumBlockAddressSpace,
      FPriorMemoryManagerState.ReservedMediumBlockAddressSpace);
    Inc(TotalReserved, FMemoryManagerState.ReservedMediumBlockAddressSpace);
    Inc(PriorTotalReserved, FPriorMemoryManagerState.ReservedMediumBlockAddressSpace);
    if FMemoryManagerState.ReservedMediumBlockAddressSpace > 0 then
      sgBlockStatistics.Cells[4, I] := FormatFloat('0.##%', FMemoryManagerState.TotalAllocatedMediumBlockSize /
        FMemoryManagerState.ReservedMediumBlockAddressSpace * 100)
    else
      sgBlockStatistics.Cells[4, I] := 'N/A';

    I := Length(FMemoryManagerState.SmallBlockTypeStates) + 2;
    SetValue(1, I, FMemoryManagerState.AllocatedLargeBlockCount, FPriorMemoryManagerState.AllocatedLargeBlockCount);
    Inc(TotalBlocks, FMemoryManagerState.AllocatedLargeBlockCount);
    Inc(PriorTotalBlocks, FPriorMemoryManagerState.AllocatedLargeBlockCount);
    SetValue(2, I, FMemoryManagerState.TotalAllocatedLargeBlockSize,
      FPriorMemoryManagerState.TotalAllocatedLargeBlockSize);
    Inc(TotalAllocated, FMemoryManagerState.TotalAllocatedLargeBlockSize);
    Inc(PriorTotalAllocated, FPriorMemoryManagerState.TotalAllocatedLargeBlockSize);
    SetValue(3, I, FMemoryManagerState.ReservedLargeBlockAddressSpace,
      FPriorMemoryManagerState.ReservedLargeBlockAddressSpace);
    Inc(TotalReserved, FMemoryManagerState.ReservedLargeBlockAddressSpace);
    Inc(PriorTotalReserved, FPriorMemoryManagerState.ReservedLargeBlockAddressSpace);
    if FMemoryManagerState.ReservedLargeBlockAddressSpace > 0 then
      sgBlockStatistics.Cells[4, I] := FormatFloat('0.##%', FMemoryManagerState.TotalAllocatedLargeBlockSize /
        FMemoryManagerState.ReservedLargeBlockAddressSpace * 100)
    else
      sgBlockStatistics.Cells[4, I] := 'N/A';

    I := Length(FMemoryManagerState.SmallBlockTypeStates) + 3;
    SetValue(1, I, TotalBlocks, PriorTotalBlocks);
    SetValue(2, I, TotalAllocated, PriorTotalAllocated);
    SetValue(3, I, TotalReserved, PriorTotalReserved);
    if TotalReserved > 0 then
      sgBlockStatistics.Cells[4, I] := FormatFloat('0.##%', TotalAllocated / TotalReserved * 100)
    else
      sgBlockStatistics.Cells[4, I] := 'N/A';
  end;

  function CompareSizes(Item1, Item2: Pointer): Integer;
  begin
    if Cardinal(Item1) = Cardinal(Item2) then
      Result := 0
    else if Cardinal(Item1) > Cardinal(Item2) then
      Result := -1
    else
      Result := 1;
  end;

  procedure UpdateStatistics;
  var
    MinQuota, MaxQuota: DWORD;
    SystemInfo: TSystemInfo;
    MemoryStatus: TMemoryStatus;
    MemoryStatusEx: TMemoryStatusEx;
    ProcessMemoryCounters: TProcessMemoryCounters;
    BasicInformation: TSystemBasicInformation;
    I, Last: Integer;
  begin
    mVMStatistics.Lines.BeginUpdate;
    try
      mVMStatistics.Clear;
      MinQuota := 0;
      MaxQuota := 0;
      if Assigned(GlobalMemoryStatusEx) then
      begin
        ZeroMemory(@MemoryStatusEx, SizeOf(MemoryStatusEx));
        MemoryStatusEx.dwLength := SizeOf(MemoryStatusEx);
        if not GlobalMemoryStatusEx(MemoryStatusEx) then
          mVMStatistics.Lines.Add('GlobalMemoryStatusEx err: ' + SysErrorMessage(GetLastError));
      end
      else
      begin
        MemoryStatus.dwLength := SizeOf(MemoryStatus);
        GlobalMemoryStatus(MemoryStatus);
      end;
      FreeBlocks.Sort(@CompareSizes);
      GetProcessWorkingSetSize(GetCurrentProcess, MinQuota, MaxQuota);
      GetSystemInfo(SystemInfo);

      with mVMStatistics.Lines do
      begin
        Add('System Info:');
        Add('------------');
        Add('Processor Count                   = ' + IntToStr(SystemInfo.dwNumberOfProcessors));
        Add('Allocation Granularity            = ' + IntToStr(SystemInfo.dwAllocationGranularity));
        if Assigned(GlobalMemoryStatusEx) then
        begin
          Add('Available Physical Memory         = ' + Int64ToKStringFormatted(MemoryStatusEx.ullAvailPhys));
          Add('Total Physical Memory             = ' + Int64ToKStringFormatted(MemoryStatusEx.ullTotalPhys));
          Add('Available Virtual Memory          = ' + Int64ToKStringFormatted(MemoryStatusEx.ullAvailVirtual));
          Add('Total Virtual Memory              = ' + Int64ToKStringFormatted(MemoryStatusEx.ullTotalVirtual));
          Add('Total Virtual Extended Memory     = ' + Int64ToKStringFormatted(MemoryStatusEx.ullAvailExtendedVirtual));
        end
        else
        begin
          Add('Available Physical Memory         = ' + CardinalToKStringFormatted(MemoryStatus.dwAvailPhys));
          Add('Total Physical Memory             = ' + CardinalToKStringFormatted(MemoryStatus.dwTotalPhys));
          Add('Available Virtual Memory          = ' + CardinalToKStringFormatted(MemoryStatus.dwAvailVirtual));
          Add('Total Virtual Memory              = ' + CardinalToKStringFormatted(MemoryStatus.dwTotalVirtual));
        end;
        if Assigned(NtQuerySystemInformation) then
          if NtQuerySystemInformation(SystemBasicInformation, @BasicInformation, SizeOf(BasicInformation), nil) = 0 then
          begin
            Add('Maximum Increment                 = ' + CardinalToKStringFormatted(BasicInformation.uKeMaximumIncrement));
            Add('Page Size                         = ' + CardinalToKStringFormatted(BasicInformation.uPageSize));
            Add('Number of Physical Pages          = ' + CardinalToKStringFormatted(BasicInformation.uMmNumberOfPhysicalPages));
            Add('Lowest Physical Page              = ' + CardinalToStringFormatted(BasicInformation.uMmLowestPhysicalPage));
            Add('Highest Physical Page             = ' + CardinalToKStringFormatted(BasicInformation.uMmHighestPhysicalPage));
          end;
        if GetProcessMemoryInfo(GetCurrentProcess, @ProcessMemoryCounters, SizeOf(ProcessMemoryCounters)) then
        begin
          Add('Page Fault Count                  = ' + CardinalToKStringFormatted(ProcessMemoryCounters.PageFaultCount));
          Add('Peak Working Set Size             = ' + CardinalToKStringFormatted(ProcessMemoryCounters.PeakWorkingSetSize));
          Add('Working Set Size                  = ' + CardinalToKStringFormatted(ProcessMemoryCounters.WorkingSetSize));
          Add('Quota Peak Paged Pool Usage       = ' + CardinalToKStringFormatted(ProcessMemoryCounters.QuotaPeakPagedPoolUsage));
          Add('Quota Paged Pool Usage            = ' + CardinalToStringFormatted(ProcessMemoryCounters.QuotaPagedPoolUsage));
          Add('Quota Peak Non-Paged Pool Usage  = ' + CardinalToStringFormatted(ProcessMemoryCounters.QuotaPeakNonPagedPoolUsage));
          Add('Quota Non-Paged Pool Usage       = ' + CardinalToStringFormatted(ProcessMemoryCounters.QuotaNonPagedPoolUsage));
          Add('Pagefile Usage                    = ' + CardinalToKStringFormatted(ProcessMemoryCounters.PagefileUsage));
          Add('Peak Pagefile Usage               = ' + CardinalToKStringFormatted(ProcessMemoryCounters.PeakPagefileUsage));
        end;
        Add('');
        Add('Process Info: PID (' + IntToStr(GetCurrentProcessId) + ')');
        Add('------------------------');
        Add('Minimum Address                   = ' + CardinalToStringFormatted(Cardinal(SystemInfo.lpMinimumApplicationAddress)));
        Add('Maximum VM Address                = ' + CardinalToKStringFormatted(Cardinal(SystemInfo.lpMaximumApplicationAddress)));
        Add('Page Protection & Commit Size     = ' + IntToStr(SystemInfo.dwPageSize));
        Add('');
        Add('Quota info:');
        Add('-----------');
        Add('Minimum Quota                     = ' + CardinalToStringFormatted(MinQuota));
        Add('Maximum Quota                     = ' + CardinalToStringFormatted(MaxQuota));
        Add('');
        Add('VM Info:');
        Add('--------');
        Add('Total Free                        = ' + CardinalToKStringFormatted(TotalFree));
        Add('Total Reserve                     = ' + CardinalToKStringFormatted(TotalReserve));
        Add('Total Commit                      = ' + CardinalToKStringFormatted(TotalCommit));
        if FreeBlocks.Count > 9 then
          Last := 8
        else
          Last := FreeBlocks.Count - 1;
        for I := 0 to Last do
          Add('Largest Free Block ' + IntToStr(I + 1) + '.             = ' +
            CardinalToKStringFormatted(Cardinal(FreeBlocks.List[I])));
        Add('');
        Add('FastMM4 Info:');
        Add('-------------');
        Add('Total Blocks                      = ' + CardinalToStringFormatted(TotalBlocks));
        Add('Total Allocated                   = ' + CardinalToStringFormatted(TotalAllocated));
        Add('Total Reserved                    = ' + CardinalToStringFormatted(TotalReserved));
      end;
    finally
      mVMStatistics.Lines.EndUpdate;
    end;
  end;

begin
  TotalFree := 0;
  TotalCommit := 0;
  TotalReserve := 0;
  TotalBlocks := 0;
  TotalAllocated := 0;
  TotalReserved := 0;
  PriorTotalBlocks := 0;
  PriorTotalAllocated := 0;
  PriorTotalReserved := 0;
  SaveCursor := Screen.Cursor;
  Screen.Cursor := crHourGlass;
  FreeBlocks := TList.Create;
  try
    GetMemoryManagerState(FMemoryManagerState);
    GetMemoryMap(TMemoryMap(FMemoryMapEx));
    FindModules(FMemoryMapEx);
    UpdateVMDump;
    UpdateBlockStatistics;
    UpdateStatistics;
    dgMemoryMap.Invalidate;
    FPriorMemoryManagerState := FMemoryManagerState;
  finally
    FreeAndNil(FreeBlocks);
    Screen.Cursor := SaveCursor;
  end;
end;

procedure TfFastMMUsageTracker.sgBlockStatisticsDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect;
  State: TGridDrawState);
var
  S: string;
  SaveColor, Color: TColor;
  Difference, TextHeight, TextTop: Integer;
begin
  Difference := Integer(sgBlockStatistics.Objects[ACol, ARow]);
  if Difference <> 0 then
  begin
    SaveColor := sgBlockStatistics.Canvas.Brush.Color;
    if Difference < 0 then
      Color := clLime
    else
      Color := clRed;
    sgBlockStatistics.Canvas.Brush.Color := Color;
    sgBlockStatistics.Canvas.Font.Color := clWindowText;
    S := sgBlockStatistics.Cells[ACol, ARow];
    TextHeight := sgBlockStatistics.Canvas.TextHeight(S);
    TextTop := (Rect.Bottom - Rect.Top - TextHeight) div 2;
    sgBlockStatistics.Canvas.TextRect(Rect, Rect.Left + 2, Rect.Top + TextTop, S);
    sgBlockStatistics.Canvas.Brush.Color := SaveColor;
  end;
end;

procedure TfFastMMUsageTracker.tTimerTimer(Sender: TObject);
begin
  tTimer.Enabled := False;
  try
    RefreshSnapshot;
  finally
    tTimer.Enabled := True;
  end;
end;

procedure TfFastMMUsageTracker.bCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfFastMMUsageTracker.dgMemoryMapDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect;
  State: TGridDrawState);
var
  Color: TColor;
  Chunk: Integer;
begin
  Chunk := ARow * dgMemoryMap.ColCount + ACol;
  case FMemoryMapEx[Chunk] of
    csExAllocated: Color := $9090FF;
    csExReserved: Color := $90F090;
    csExSysAllocated: Color := $707070;
    csExSysExe: Color := clRed;
    csExSysDLL: Color := clBlue;
    csExSysReserved: Color := clSilver;
  else
    Color := clWhite;
  end;
  dgMemoryMap.Canvas.Brush.Color := Color;
  if State = [] then
    dgMemoryMap.Canvas.FillRect(Rect)
  else
    dgMemoryMap.Canvas.Rectangle(Rect);
end;

procedure TfFastMMUsageTracker.dgMemoryMapSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
var
  Chunk: Cardinal;
  Info: TMemoryBasicInformation;
  FileName: array[0..MAX_PATH] of Char;
begin
  eDLLName.Text := '';
  Chunk := ARow * dgMemoryMap.ColCount + ACol;
  eAddress.Text := Format('$%0.8x', [Chunk shl 16]);
  case FMemoryMapEx[Chunk] of
    csExAllocated: eState.Text := 'FastMM Allocated';
    csExReserved: eState.Text := 'FastMM Reserved';
    csExSysAllocated: eState.Text := 'System Allocated';
    csExSysExe:
      begin
        eState.Text := 'System Exe';
        VirtualQuery(Pointer(Chunk shl 16), Info, SizeOf(Info));
        if GetModuleFileName(Cardinal(Info.AllocationBase), FileName, MAX_PATH) <> 0 then
          eDLLName.Text := FileName;
      end;
    csExSysDLL:
      begin
        eState.Text := 'System/User DLL';
        VirtualQuery(Pointer(Chunk shl 16), Info, SizeOf(Info));
        if GetModuleFileName(Cardinal(Info.AllocationBase), FileName, MAX_PATH) <> 0 then
          eDLLName.Text := FileName;
      end;
    csExSysReserved: eState.Text := 'System Reserved';
  else
    eState.Text := 'Free';
  end;
end;

procedure TfFastMMUsageTracker.bUpdateClick(Sender: TObject);
begin
  RefreshSnapshot;
end;

procedure TfFastMMUsageTracker.ChkAutoUpdateClick(Sender: TObject);
begin
  tTimer.Enabled := ChkAutoUpdate.Checked;
end;

procedure TfFastMMUsageTracker.ChkSmallGraphClick(Sender: TObject);
begin
  UpdateGraphMetrics;
  dgMemoryMap.Invalidate;
  dgMemoryMap.SetFocus;
end;

procedure TfFastMMUsageTracker.sgVMDumpMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if (Button = mbLeft) and (Shift = [ssLeft]) then
    (Sender as TStringGrid).MouseToCell(X, Y, FMouseDownCell.X, FMouseDownCell.Y)
  else
  begin
    FMouseDownCell.X := 0;
    FMouseDownCell.Y := 0;
  end;
end;

procedure TfFastMMUsageTracker.sgVMDumpMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  Cell: TGridCoord;
  Grid: TStringGrid;
begin
  Grid := Sender as TStringGrid;
  if (Button = mbLeft) and (Shift = []) then
  begin
    Grid.MouseToCell(X, Y, Cell.X, Cell.Y);
    if CompareMem(@Cell, @FMouseDownCell, SizeOf(Cell)) and (Cell.Y < Grid.FixedRows) and
      (Cell.X >= Grid.FixedCols) then
      HeaderClicked(Grid, Cell);
  end;
  FMouseDownCell.X := 0;
  FMouseDownCell.Y := 0;
end;

procedure TfFastMMUsageTracker.sgVMDumpDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect;
  State: TGridDrawState);
var
  Marker: Char;
  Grid: TStringGrid;
begin
  Grid := Sender as TStringGrid;
  if (ACol >= Grid.FixedCols) and (ARow = 0) and (Grid.Objects[ACol, ARow] <> nil) then
  begin
    { Triangles of the font Marlett show the sort direction }
    if Integer(Grid.Objects[ACol, ARow]) > 0 then
      Marker := 't'
    else
      Marker := 'u';
    with Grid.Canvas do
    begin
      Font.Name := 'Marlett';
      Font.Charset := SYMBOL_CHARSET;
      Font.Size := 12;
      TextOut(Rect.Right - TextWidth(Marker), Rect.Top, Marker);
      Font := Grid.Font;
    end;
  end;
end;

procedure TfFastMMUsageTracker.siMM4AllocationCopyAlltoClipboardClick(Sender: TObject);
begin
  CopyGridContentsToClipboard(sgBlockStatistics);
end;

procedure TfFastMMUsageTracker.miVMDumpCopyAlltoClipboardClick(Sender: TObject);
begin
  CopyGridContentsToClipboard(sgVMDump);
end;

procedure TfFastMMUsageTracker.miGeneralInformationCopyAlltoClipboardClick(Sender: TObject);
begin
  with mVMStatistics do
  begin
    Lines.BeginUpdate;
    try
      SelectAll;
      CopyToClipboard;
      SelStart := 0;
    finally
      Lines.EndUpdate;
    end;
  end;
end;

procedure InitProcedures;
begin
  if Win32Platform = VER_PLATFORM_WIN32_NT then
  begin
    GlobalMemoryStatusEx := GetProcAddress(GetModuleHandle('kernel32.dll'), 'GlobalMemoryStatusEx');
    NtQuerySystemInformation := GetProcAddress(GetModuleHandle('ntdll.dll'), 'NtQuerySystemInformation');
  end;
end;

initialization
  InitProcedures;

end.
