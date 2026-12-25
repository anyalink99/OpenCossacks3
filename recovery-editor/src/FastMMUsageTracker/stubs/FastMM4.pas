unit FastMM4;

interface

const
  NumSmallBlockTypes = 56;

type
  TSmallBlockTypeState = packed record
    { The internal size of the block type }
    InternalBlockSize: Cardinal;
    { Useable block size: the number of non-reserved bytes inside the block }
    UseableBlockSize: Cardinal;
    AllocatedBlockCount: Cardinal;
    ReservedAddressSpace: Cardinal;
  end;
  TSmallBlockTypeStates = array[0..NumSmallBlockTypes - 1] of TSmallBlockTypeState;

  TMemoryManagerState = packed record
    SmallBlockTypeStates: TSmallBlockTypeStates;
    AllocatedMediumBlockCount: Cardinal;
    TotalAllocatedMediumBlockSize: Cardinal;
    ReservedMediumBlockAddressSpace: Cardinal;
    AllocatedLargeBlockCount: Cardinal;
    TotalAllocatedLargeBlockSize: Cardinal;
    ReservedLargeBlockAddressSpace: Cardinal;
  end;

  TChunkStatus = (csUnallocated, csAllocated, csReserved, csSysAllocated, csSysReserved);
  TMemoryMap = array[0..65535] of TChunkStatus;

procedure GetMemoryManagerState(var AMemoryManagerState: TMemoryManagerState); // @0040A434
procedure GetMemoryMap(var AMemoryMap: TMemoryMap); // @0040A558

implementation

procedure GetMemoryManagerState(var AMemoryManagerState: TMemoryManagerState);
begin
end;

procedure GetMemoryMap(var AMemoryMap: TMemoryMap);
begin
end;

end.
