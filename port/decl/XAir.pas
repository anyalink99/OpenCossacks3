unit XAir;
{$I oc3.inc}

{ The class of the native unit XAir (unit name of its detached TypeInfo record; IDR segment _Unit239)
  declared by the thirty-eighth class witness route (class-metadata-witness-38, CORE14) and renamed
  to its parser-evidenced / descriptive field names so discover.natural() selects its witness metadata.
  Only the layout is described: the methods stay native. }

interface

uses OSWVectorTypes, XDateTimeManager;

type
  TXAir = class(TObject)
  private
    FActive: Boolean;                            { 04 }
    FDateTimeManager: TXDateTimeManager;         { 08 }
    FWeather: Word;                              { 0C }
    FWeatherTarget: Word;                        { 0E }
    FWeatherIntervalTarget: Word;                { 10 }
    FWeatherRandomStart: Word;                   { 12 }
    FWeatherRandomEnd: Word;                     { 14 }
    FWeatherRandom: Boolean;                     { 16 }
    FWindVector: TVector;                        { 18 }
    FWindVectorTarget: TVector;                  { 28 }
    FWindIntervalTarget: Word;                   { 38 }
    FWindRandom: Boolean;                        { 3A }
    FFileName: String;                           { 3C }
    FWeatherStart: Word;                         { 40 }
    FWeatherStartTime: Integer;                  { 44 }
    FWindStart: TVector;                         { 48 }
    FWindStartTime: Integer;                     { 58 }
  end;

implementation

end.
