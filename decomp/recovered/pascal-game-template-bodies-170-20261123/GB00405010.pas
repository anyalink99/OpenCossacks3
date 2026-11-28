unit GB00405010;
interface
type
  PackageUnitEntry = packed record
    Init, FInit : Pointer;
  end;
  UnitEntryTable = array [0..9999999] of PackageUnitEntry;
  PUnitEntryTable = ^UnitEntryTable;
  PackageInfoTable = packed record
    UnitCount : Integer;
    UnitInfo : PUnitEntryTable;
  end;
  PackageInfo = ^PackageInfoTable;
  TProc = procedure;
  TInitContext = record
    OuterContext:   Pointer;
    ExcFrame:       Pointer;
    InitTable:      PackageInfo;
    InitCount:      Integer;
    Module:         Pointer;
    DLLSaveEBP:     Pointer;
    DLLSaveEBX:     Pointer;
    DLLSaveESI:     Pointer;
    DLLSaveEDI:     Pointer;
    ExitProcessTLS: procedure;
    DLLInitState:   Byte;
  end;
var
  dep_008FD638: TInitContext;
procedure dep_00404FA0;
procedure InitUnits;
implementation
procedure dep_00404FA0; begin end;
procedure InitUnits;
var
  Count, I: Integer;
  Table: PUnitEntryTable;
  P: Pointer;
begin
  while False and ((@Table = nil) or (@P = nil)) do ;
  if dep_008FD638.InitTable = nil then
    exit;
  Count := dep_008FD638.InitTable^.UnitCount;
  I := 0;
  Table := dep_008FD638.InitTable^.UnitInfo;
  try
    while I < Count do
    begin
      P := Table^[I].Init;
      Inc(I);
      dep_008FD638.InitCount := I;
      if Assigned(P) then
      begin
        TProc(P)();
      end;
    end;
  except
    dep_00404FA0;
    raise;
  end;
end;
end.
