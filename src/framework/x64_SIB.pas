unit x64_Sib;

interface

uses x64_Registers;

type
  TX64_SIB_Scale = (x64sib_Scale0, x64sib_Scale1, x64sib_Scale2, x64sib_Scale3); // @size $01
  TX64_SIB = packed object // @size $03
    Scale: TX64_SIB_Scale; // @offset $00
    Index: TX64_RegisterCode; // @offset $01
    Base: TX64_RegisterCode; // @offset $02
    procedure Reset; // @addr $52D7C4
    function AsByte: Byte; // @addr $52D7D0
  end;

function x64_SIBIndexToScale(Index: Integer): TX64_SIB_Scale; // @addr $52D7B8
function x64_SIBScaleToIndex(Scale: TX64_SIB_Scale): Integer; // @unbound

implementation

function x64_SIBScaleToIndex(Scale: TX64_SIB_Scale): Integer;
begin
  Result := Ord(Scale);
end;

{ @routine $52D7B8 x64_SIBIndexToScale }
function x64_SIBIndexToScale(Index: Integer): TX64_SIB_Scale;
begin
  if (Index >= 0) and (Index <= 3) then
    Result := TX64_SIB_Scale(Index)
  else
    Result := x64sib_Scale0;
end;
{ @end $52D7B8 }

{ @routine $52D7C4 TX64_SIB_Reset }
procedure TX64_SIB.Reset;
begin
  Scale := x64sib_Scale0;
  Index := x64reg_Code0;
  Base := x64reg_Code0;
end;
{ @end $52D7C4 }

{ @routine $52D7D0 TX64_SIB_AsByte }
function TX64_SIB.AsByte: Byte;
begin
  Result := (Ord(Scale) shl 6) or (Ord(Index) shl 3) or Ord(Base);
end;
{ @end $52D7D0 }

// @unit-initialization $52D818
// @unit-finalization $52D7E8
initialization
finalization
end.
