unit XSeasonType;

interface

type
  TXSeasonType = (stSummer, stAutumn, stWinter, stSpring); // @size $01

function SeasonTypesAsString(Season: TXSeasonType): AnsiString; // @addr $5768DC
function SeasonTypeToStr(Season: TXSeasonType): AnsiString; // @addr $5768F8

function StrToSeasonType(const Name: AnsiString): TXSeasonType; // @addr $576914

const
  SeasonTypes: array[0..3] of TXSeasonType = (stSummer, stAutumn, stWinter, stSpring);

var
  SeasonStrings: array[0..3] of AnsiString = ('Summer', 'Autumn', 'Winter', 'Spring'); // @addr $8F6F8C

implementation

uses SysUtils;

{ @routine $5768DC SeasonTypesAsString }
function SeasonTypesAsString(Season: TXSeasonType): AnsiString;
begin
  Result := SeasonStrings[Ord(Season)];
end;
{ @end $5768DC }

{ @routine $5768F8 SeasonTypeToStr }
function SeasonTypeToStr(Season: TXSeasonType): AnsiString;
begin
  Result := SeasonStrings[Ord(Season)];
end;
{ @end $5768F8 }

{ @routine $576914 StrToSeasonType }
function StrToSeasonType(const Name: AnsiString): TXSeasonType;
begin
  if SameText(Name, 'Summer') then Result := stSummer
  else if SameText(Name, 'Autumn') then Result := stAutumn
  else if SameText(Name, 'Winter') then Result := stWinter
  else if SameText(Name, 'Spring') then Result := stSpring
  else Result := stSummer;
end;
{ @end $576914 }

// @unit-initialization $5769F4
// @unit-finalization $5769AC
initialization
end.
