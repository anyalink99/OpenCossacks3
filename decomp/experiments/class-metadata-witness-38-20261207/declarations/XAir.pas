unit XAir;

{ The class of the native unit XAir (unit name of its detached TypeInfo record; IDR segment _Unit239)
  declared by the thirty-eighth class witness route (class-metadata-witness-38, CORE14). Only the layout is
  described: the methods stay native. }

interface

uses OSWVectorTypes, XDateTimeManager;

type
  { Thirty-eighth route (class-metadata-witness-38, CORE14): the air state of the environment (descriptive names: no
    RTTI). }
  TXAir = class(TObject)
  private
    FActive: Boolean;                            { 04 }
    FDateTimeManager: TXDateTimeManager;         { 08 }
    FValue0C: Word;                              { 0C }
    FValue0E: Word;                              { 0E }
    FValue10: Word;                              { 10 }
    FValue12: Word;                              { 12 }
    FValue14: Word;                              { 14 }
    FFlag16: Boolean;                            { 16 }
    FColor18: TVector;                           { 18 }
    FColor28: TVector;                           { 28 }
    FValue38: Word;                              { 38 }
    FFlag3A: Boolean;                            { 3A }
    FFileName: String;                           { 3C }
    FValue40: Word;                              { 40 }
    FValue44: Integer;                           { 44 }
    FColor48: TVector;                           { 48 }
    FSeconds58: Integer;                         { 58 }
  end;

implementation

end.
