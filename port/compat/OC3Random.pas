unit OC3Random;
{ Delphi 7 System.Random / RandSeed (32-bit linear congruential generator), needed for lockstep, replay and save
  compatibility. FPC's own Random uses a different generator. Use this unit after System in game units:
  its Random, Randomize and RandSeed shadow the RTL ones. Checked against System.@RandInt (0x403A0C) and
  System.@RandExt (0x403A28) in the game executable: IMUL RandSeed,$08088405 / INC / MUL range, and
  Cardinal(RandSeed) * 2^-32 (Double constant) loaded through FILD. }
{$I oc3.inc}
interface

var
  RandSeed: LongInt = 0;
  SeedHeld: Boolean = False;                       { PORT: Randomize does nothing (test stand saves.py) }

function Random(const ARange: LongInt): LongInt; overload;
function Random: Extended; overload;
procedure Randomize;

implementation

uses
  Windows;

{$PUSH}{$Q-}{$R-} { the generator wraps as in the original }
function Random(const ARange: LongInt): LongInt;
begin
  RandSeed := LongInt(Cardinal(RandSeed) * $08088405 + 1);
  Result := LongInt((UInt64(Cardinal(RandSeed)) * UInt64(Cardinal(ARange))) shr 32);
end;
{$POP}

{$PUSH}{$Q-}{$R-} { the generator wraps as in the original }
function Random: Extended;
const
  Two2Neg32: Extended = 1.0 / 4294967296.0;
begin
  RandSeed := LongInt(Cardinal(RandSeed) * $08088405 + 1);
  Result := Cardinal(RandSeed) * Two2Neg32;
end;
{$POP}

procedure Randomize;
var
  Counter: Int64;
begin
  if SeedHeld then Exit;
  if QueryPerformanceCounter(Counter) then
    RandSeed := LongInt(Counter)
  else
    RandSeed := LongInt(GetTickCount);
end;

end.
