unit x64_Memory;

interface

uses x64_Types, x64_Immediate, x64_Registers;

type
  TX64_MemScale = (
    x64mem_Scale0, x64mem_Scale1, x64mem_Scale2, x64mem_Scale4, x64mem_Scale8); // @size 1
  TX64_Memory = packed object // @size $09
    Base: TX64_Register; // @offset $00
    Index: TX64_Register; // @offset $02
    Scale: TX64_MemScale; // @offset $04
    Displacement: TX64_Immediate; // @offset $05
    procedure Reset; // @addr $51B52C
  end;

function x64_MemScaleToIndex(Scale: TX64_MemScale): Integer; // @addr $51B528

function x64_MemIndexToScale(Index: Integer): TX64_MemScale; // @unbound

function x64_ToString(Scale: TX64_MemScale): AnsiString; overload; // @unbound

function x64_ToString(const Memory: TX64_Memory; ExtendedIndex, ExtendedBase: Boolean; Size: TX64_Size): AnsiString; overload; // @unbound

implementation

function x64_ToString(Scale: TX64_MemScale): AnsiString;
begin
  Result := '';
  case Scale of
    x64mem_Scale1: Result := '01';
    x64mem_Scale2: Result := '02';
    x64mem_Scale4: Result := '04';
    x64mem_Scale8: Result := '08';
  end;
end;

function x64_ToString(const Memory: TX64_Memory; ExtendedIndex, ExtendedBase: Boolean; Size: TX64_Size): AnsiString;
begin
  Result := '';
  if Memory.Base.RegisterType <> x64reg_None then
  begin
    Result := x64_Registers.x64_ToString(Memory.Base, ExtendedBase, Size);
    if (Memory.Scale <> x64mem_Scale0) and (Memory.Index.RegisterType <> x64reg_None) then
      Result := Result + '+';
  end;
  if (Memory.Index.RegisterType <> x64reg_None) and (Memory.Scale <> x64mem_Scale0) then
    Result := x64_Registers.x64_ToString(Memory.Index, ExtendedIndex, Size) + x64_ToString(Memory.Scale);
  if Memory.Displacement.MinSize(True) <> x64size_0 then
    Result := Result + x64_Immediate.x64_ToString(Memory.Displacement, True);
end;

{ @routine $51B528 x64_MemScaleToIndex }
function x64_MemScaleToIndex(Scale: TX64_MemScale): Integer;
begin
  Result := Ord(Scale);
end;
{ @end $51B528 }

function x64_MemIndexToScale(Index: Integer): TX64_MemScale;
begin
  if (Index >= 0) and (Index <= Ord(High(TX64_MemScale))) then Result := TX64_MemScale(Index)
  else Result := x64mem_Scale0;
end;

{ @routine $51B52C TX64_Memory_Reset }
procedure TX64_Memory.Reset;
begin
  Base.Reset;
  Index.Reset;
  Displacement.Reset;
  Scale := x64mem_Scale0;
end;
{ @end $51B52C }

// @unit-initialization $51B57C
// @unit-finalization $51B54C
initialization
finalization
end.
