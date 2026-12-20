unit GameUnit158;
{$I oc3.inc}

{ Season names (native unit GameUnit158, code 0x5768DC..0x5769FB, right after the TXSeasonType TypeInfo 0x57684C;
  name table 0x8F6F8C). Ported from the disassembly of decomp/game-g/cossacks.exe. }

interface

uses
  XSeasonType;

type
  TXSeasonType = XSeasonType.TXSeasonType;

const
  { typed constant at 0x8F6F8C (finalized by 0x5769AC) }
  XSeasonNames: array[TXSeasonType] of AnsiString = ('Summer', 'Autumn', 'Winter', 'Spring');

function Sub_005768DC(Season: TXSeasonType): AnsiString;   { season -> name }
function Sub_005768F8(Season: TXSeasonType): AnsiString;   { same code as 0x5768DC }
function Sub_00576914(const S: AnsiString): TXSeasonType;  { name -> season (SameText), stSummer when unknown }

implementation

uses
  SysUtils;

{ 0x5768DC }
function Sub_005768DC(Season: TXSeasonType): AnsiString;
begin
  Result := XSeasonNames[Season];
end;

{ 0x5768F8 }
function Sub_005768F8(Season: TXSeasonType): AnsiString;
begin
  Result := XSeasonNames[Season];
end;

{ 0x576914 }
function Sub_00576914(const S: AnsiString): TXSeasonType;
begin
  if SameText(S, 'Summer') then
    Result := stSummer
  else if SameText(S, 'Autumn') then
    Result := stAutumn
  else if SameText(S, 'Winter') then
    Result := stWinter
  else if SameText(S, 'Spring') then
    Result := stSpring
  else
    Result := stSummer;
end;

end.
