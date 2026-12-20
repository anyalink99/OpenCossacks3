{ OpenCossacks3 port: compiler settings shared by every unit.
  Data layouts must stay identical to the original Delphi 7 game (files, saves, replays, network). }
{$MODE DELPHI}
{$H+}
{$PACKENUM 1}      // Delphi 7 $Z1: enums take the smallest size
{$PACKSET 1}       // Delphi set sizes: 1, 2, 4 or 32 bytes
{$PACKRECORDS 8}   // Delphi 7 $A8 field alignment
{$ASMMODE INTEL}
{$IFDEF CPUX86_64}
  {$DEFINE OC3_EXTENDED_IS_DOUBLE}  // win64: Extended = Double; simulation not bit-compatible
{$ENDIF}
