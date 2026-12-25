unit TntClasses;

interface

uses
  Classes;

type
  TTntStrings = class(TPersistent)
  protected
    function Get(Index: Integer): WideString; virtual; abstract;
    function GetCapacity: Integer; virtual; abstract;
    function GetCount: Integer; virtual; abstract;
    function GetObject(Index: Integer): TObject; virtual; abstract;
    function GetTextStr: WideString; virtual; abstract;
    procedure Put(Index: Integer; const S: WideString); virtual; abstract;
    procedure PutObject(Index: Integer; AObject: TObject); virtual; abstract;
    procedure SetCapacity(NewCapacity: Integer); virtual; abstract;
    procedure SetTextStr(const Value: WideString); virtual; abstract;
    procedure SetUpdateState(Updating: Boolean); virtual; abstract;
    function CompareStrings(const S1, S2: WideString): Integer; virtual; abstract;
  public
    function Add(const S: WideString): Integer; virtual; abstract;
    property Count: Integer read GetCount;
    property Objects[Index: Integer]: TObject read GetObject write PutObject;
    property Strings[Index: Integer]: WideString read Get write Put; default;
  end;

implementation


end.
