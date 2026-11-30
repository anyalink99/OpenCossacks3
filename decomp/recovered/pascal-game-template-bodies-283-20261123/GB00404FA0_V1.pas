{$H+,I-,R-,O+,W-}
unit GB00404FA0_V1;
interface
var
  dep_008FD638: TInitContext;
procedure FinalizeUnits;
implementation
type
  TProc = procedure;

procedure FinalizeUnits;
var
  Count: Integer;
  Table: PUnitEntryTable;
  P: Pointer;
begin
  if dep_008FD638.InitTable = nil then
    exit;
  Count := dep_008FD638.InitCount;
  Table := dep_008FD638.InitTable^.UnitInfo;
  try
    while Count > 0 do
    begin
      Dec(Count);
      dep_008FD638.InitCount := Count;
      P := Table^[Count].FInit;
      if Assigned(P) then
      begin
        TProc(P)();
      end;
    end;
  except
    FinalizeUnits;  { try to finalize the others }
    raise;
  end;
end;
end.
