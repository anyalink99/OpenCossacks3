unit XBits;

interface

function IsBit_InMask(Value, Mask: Cardinal): Boolean; // @unbound
function IsBit_Include(Value, Mask: Cardinal): Boolean; // @unbound
function Bit_Exclude(Value, Mask: Cardinal): Cardinal; // @unbound
function Bit_Include(Value, Mask: Cardinal): Cardinal; // @unbound
function Bit_Mask(Value, Mask: Cardinal): Cardinal; // @unbound
function Bit_SetMasked(Value, Bits, Mask: Cardinal): Cardinal; // @unbound

implementation

function IsBit_InMask(Value, Mask: Cardinal): Boolean;
begin
  Result := (Value and Mask) <> 0;
end;

function IsBit_Include(Value, Mask: Cardinal): Boolean;
begin
  Result := (Value and Mask) = Mask;
end;

function Bit_Exclude(Value, Mask: Cardinal): Cardinal;
begin
  Result := Value and not Mask;
end;

function Bit_Include(Value, Mask: Cardinal): Cardinal;
begin
  Result := Value or Mask;
end;

function Bit_Mask(Value, Mask: Cardinal): Cardinal;
begin
  Result := Value and Mask;
end;

function Bit_SetMasked(Value, Bits, Mask: Cardinal): Cardinal;
begin
  Result := Bit_Exclude(Value, Mask) or Bit_Mask(Bits, Mask);
end;

// @unit-initialization $73BB1C
// @unit-finalization $73BAEC
initialization
finalization
end.
