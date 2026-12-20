unit X64_Immediate;
{$I oc3.inc}

{ Immediate/scalar helpers of the script x86 code generator (native unit X64_Immediate, IDR _Unit182).
  Ported from this repository's decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe. }

interface

type
  TScalar32 = packed record
    case Byte of
      0: (Value: LongInt);
      1: (Bytes: array[0..3] of Byte);
  end;
  PScalar32 = ^TScalar32;

function Sub_0051B46C(var Value: TScalar32; Signed: Boolean): Byte;     { ScalarWidth: 0 none, 1 byte, 2 word, 3 dword }
procedure Sub_0051B4CC(var Value: TScalar32);                            { ClearScalar }
procedure Sub_0051B4DC(var Value: TScalar32; Number: LongInt);           { SetImmediate }
function Sub_0051B4EC(A: Pointer): Cardinal;                             { first dword of a scalar }

function ScalarWidth(var Value: TScalar32; Signed: Boolean): Byte; inline;
procedure ClearScalar(var Value: TScalar32); inline;
procedure SetImmediate(var Value: TScalar32; Number: LongInt); inline;

implementation

{ 0x51B46C }
function Sub_0051B46C(var Value: TScalar32; Signed: Boolean): Byte;
begin
  if Signed then
  begin
    if Value.Value = 0 then
      Result := 0
    else if (Value.Value < $80) and (Value.Value >= -$80) then
      Result := 1
    else if (Value.Value < $8000) and (Value.Value >= -$8000) then
      Result := 2
    else
      Result := 3;
  end
  else
  begin
    if Value.Value = 0 then
      Result := 0
    else if Cardinal(Value.Value) <= $FF then         { unsigned compare }
      Result := 1
    else if Value.Value <= $FFFF then                 { signed compare, as in the game }
      Result := 2
    else
      Result := 3;
  end;
end;

{ 0x51B4CC }
procedure Sub_0051B4CC(var Value: TScalar32);
begin
  Value.Bytes[0] := 0;
  Value.Bytes[1] := 0;
  Value.Bytes[2] := 0;
  Value.Bytes[3] := 0;
end;

{ 0x51B4DC }
procedure Sub_0051B4DC(var Value: TScalar32; Number: LongInt);
begin
  Value.Value := Number;
end;

{ 0x51B4EC }
function Sub_0051B4EC(A: Pointer): Cardinal;
begin
  Result := PCardinal(A)^;
end;

function ScalarWidth(var Value: TScalar32; Signed: Boolean): Byte;
begin
  Result := Sub_0051B46C(Value, Signed);
end;

procedure ClearScalar(var Value: TScalar32);
begin
  Sub_0051B4CC(Value);
end;

procedure SetImmediate(var Value: TScalar32; Number: LongInt);
begin
  Sub_0051B4DC(Value, Number);
end;

{ 0x51B520 / 0x51B4F0: only the unit init counter }

end.
