unit OC3ScriptMem;

{$I oc3.inc}

{ The memory of the scripts (GetMem, ReallocMem, FreeMem of the script language, 0x6C450C, 0x6C4548, 0x6C4584).

  The game's scripts read some blocks after they freed them: _ai_ArmyJoin deletes an army and then asks
  _ai_IsWaterArmy about it, _ai_CreateMinimalArmy can return an army it has just deleted. The original's memory manager
  (FastMM4, free of a small block at 0x409D48) writes only into the header in front of a freed block, so the scripts
  find what they left there: a list count of 0. FPC's heap puts its list pointers over the first 8 bytes of a freed
  block: the count became a heap address, and a loop over that list runs a billion times.

  Here every block has 16 bytes in front, which take FPC's pointers, so the contents stay until the memory is used
  again, as in the original. The last 8 of the 16 bytes hold a mark, by which the blocks are known: a pointer that
  comes from elsewhere goes to the heap as it is. A block freed twice is left alone (the original raises an error
  there, which the script function swallows). }

interface

{ nil for a size of 0 or less, as System.@GetMem of the original (0x402E7C) }
function ScriptGetMem(Size: Integer): Pointer;
procedure ScriptReallocMem(var P: Pointer; Size: Integer);
procedure ScriptFreeMem(P: Pointer);
{ P is a block of ScriptGetMem in use }
function ScriptMemOwned(P: Pointer): Boolean;

implementation

const
  cFront = 16;                            { a multiple of 16: the alignment stays that of the heap }
  cUsed = LongWord($5C3AB10C);
  cFreed = LongWord($5C3AF4EE);

type
  PMark = ^TMark;
  TMark = packed record
    Kind: LongWord;                       { cUsed or cFreed, mixed with the address }
    Check: LongWord;                      { its complement }
  end;

function MarkOf(P: Pointer): PMark; inline;
begin
  Result := PMark(PtrUInt(P) - SizeOf(TMark));
end;

procedure SetMark(P: Pointer; Kind: LongWord); inline;
begin
  MarkOf(P)^.Kind := Kind xor LongWord(PtrUInt(P));
  MarkOf(P)^.Check := not MarkOf(P)^.Kind;
end;

{ a block of the heap always has its header in front, so the 8 bytes before any pointer it gave can be read }
function HasMark(P: Pointer; Kind: LongWord): Boolean; inline;
begin
  Result := (MarkOf(P)^.Kind = Kind xor LongWord(PtrUInt(P))) and (MarkOf(P)^.Check = not MarkOf(P)^.Kind);
end;

function ScriptGetMem(Size: Integer): Pointer;
begin
  Result := nil;
  if Size <= 0 then
    Exit;
  Result := System.GetMem(PtrUInt(Size) + cFront);
  if Result = nil then
    Exit;
  Result := Pointer(PtrUInt(Result) + cFront);
  SetMark(Result, cUsed);
end;

procedure ScriptReallocMem(var P: Pointer; Size: Integer);
var
  Q: Pointer;
begin
  if P = nil then
    P := ScriptGetMem(Size)
  else if Size = 0 then
  begin
    Q := P;
    P := nil;
    ScriptFreeMem(Q);
  end
  else if HasMark(P, cUsed) then
  begin
    { a size below 0 is too large for the heap, as in the original: it raises, and P stays as it is }
    if Size < 0 then
      System.Error(reOutOfMemory);
    Q := Pointer(PtrUInt(P) - cFront);
    SetMark(P, cFreed);                   { the old block, when the memory moves }
    try
      System.ReallocMem(Q, PtrUInt(Size) + cFront);
    except
      SetMark(P, cUsed);
      raise;
    end;
    P := Pointer(PtrUInt(Q) + cFront);
    SetMark(P, cUsed);
  end
  else if not HasMark(P, cFreed) then
    System.ReallocMem(P, Size);
end;

procedure ScriptFreeMem(P: Pointer);
begin
  if P = nil then
    Exit;
  if HasMark(P, cUsed) then
  begin
    SetMark(P, cFreed);
    System.FreeMem(Pointer(PtrUInt(P) - cFront));
  end
  else if not HasMark(P, cFreed) then
    System.FreeMem(P);
end;

function ScriptMemOwned(P: Pointer): Boolean;
begin
  Result := (P <> nil) and HasMark(P, cUsed);
end;

end.
