unit XLocaleTable;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWPersistentClasses, OSWSerializer, XStateMachine, OSWVectorTypes;

type
  TXLocaleTable = class;
  TXLocaleTableList = class;

  { InstanceSize 16 }
  TXLocaleTable = class(TObject)
  public
    FStateMachineStack: TXStateMachineStack; // +4
    FFileName: string; // +8
    FID: string; // +C
    constructor Create; virtual; // @005F7DC8
    destructor Destroy; override; // @005F7E14
    procedure Clear; // @005F7E48
    procedure LoadFromFile(const FileName: string); // @005F7E54
    procedure ReplaceFromCSVFile(const FileName: string); // @005F7EC0
    procedure LoadFromCSVFile(const FileName: string; Append: Boolean); // @005F7F18
    procedure SaveToCSVFile(const FileName: string; Quote: Boolean); // @005F7F84
    function GetCount: Integer; // @005F7FE0
    function GetValueByKey(const S: string): string; // @005F7FEC
    procedure SetValueByKey(const S, S2: string); // @005F8008
    function GetKeyByIndex(Index: Integer): string; // @005F8014
    procedure SetKeyByIndex(Index: Integer; const S: string); // @005F8030
    function GetValueByIndex(Index: Integer): string; // @005F803C
    procedure SetValueByIndex(Index: Integer; const S: string); // @005F8058
    function IndexOfKey(const S: string): Integer; // @005F8064
    procedure Delete(Index: Integer); // @005F8070
    procedure Swap(Index, Index2: Integer); // @005F807C
    procedure LoadFromTXTFile(const FileName: string; Append: Boolean); // @005F8088
    procedure SaveToTXTFile(const FileName: string); // @005F8234
    property Count: Integer read GetCount; // ?
    property ValueByKey[const S: string]: string read GetValueByKey write SetValueByKey;
    property KeyByIndex[Index: Integer]: string read GetKeyByIndex write SetKeyByIndex;
    property ValueByIndex[Index: Integer]: string read GetValueByIndex write SetValueByIndex;
    property FileName: string read FFileName write FFileName; // ?
    property StateMachineStack: TXStateMachineStack read FStateMachineStack write FStateMachineStack; // ?
  end;

  { InstanceSize 20 }
  TXLocaleTableList = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    FFileName: string; // +8
    FLocaleTable: TXLocaleTable; // +C
    FField10: Boolean; // +10
    destructor Destroy; override; // @005F83A8
    constructor Create; // @005F8350
    function Add: TXLocaleTable; overload; // @005F83E0
    function Add(const A0, A1: string): TXLocaleTable; overload; // @005F8454
    procedure Delete(Index: Integer); // @005F8534
    function Count: Integer; // @005F8540
    procedure Clear; // @005F8548
    function IndexOf(const S: string): Integer; // @005F8554
    function IndexOfFile(const S: string): Integer; // @005F85A8
    function Get(Index: Integer): TXLocaleTable; // @005F85FC
    function GetValues(Index: Integer; const Key: string; UseTags: Boolean): string; overload; // @005F8610
    function GetValues(const ID, Key: string; UseTags: Boolean): string; overload; // @005F86B0
    function IsValueContainsIncludes(const S: string): Boolean; // @005F875C
    function ExecTags(const S: string): string; // @005F87B0
    function OptimizeTables: Integer; // @005F8A68
    procedure SaveToTextFile(const S: string); // @005F8C28
    procedure LoadFromTextFile(const FileName: string); // @005F8C70
    procedure FromParserStruct(Node: TOSWParserStruct); // @005F8CC8
    procedure ToParserStruct(AParserStruct: TOSWParserStruct); // @005F8DC4
    property Field10: Boolean read FField10 write FField10;
    property FileName: string read FFileName write FFileName; // ?
    property Items: TPersistentObjectList read FItems write FItems; // ?
    property LocaleTable: TXLocaleTable read FLocaleTable write FLocaleTable; // ?
  end;


implementation

uses
  OSWRegExpr;


constructor TXLocaleTable.Create; {@005F7DC8}
begin
end;

destructor TXLocaleTable.Destroy; {@005F7E14}
begin
end;

procedure TXLocaleTable.Clear; {@005F7E48}
begin
end;

procedure TXLocaleTable.LoadFromFile(const FileName: string); {@005F7E54}
begin
end;

procedure TXLocaleTable.ReplaceFromCSVFile(const FileName: string); {@005F7EC0}
begin
end;

procedure TXLocaleTable.LoadFromCSVFile(const FileName: string; Append: Boolean); {@005F7F18}
begin
end;

procedure TXLocaleTable.SaveToCSVFile(const FileName: string; Quote: Boolean); {@005F7F84}
begin
end;

function TXLocaleTable.GetCount: Integer;
begin
  Result := FStateMachineStack.GetCount;
end;

function TXLocaleTable.GetValueByKey(const S: string): string; {@005F7FEC}
begin
end;

procedure TXLocaleTable.SetValueByKey(const S, S2: string);
begin
  FStateMachineStack.SetValueByName(S, S2);
end;

function TXLocaleTable.GetKeyByIndex(Index: Integer): string;
begin
  Result := FStateMachineStack.GetNameByIndex(Index);
end;

procedure TXLocaleTable.SetKeyByIndex(Index: Integer; const S: string);
begin
  FStateMachineStack.SetNameByIndex(Index, S);
end;

function TXLocaleTable.GetValueByIndex(Index: Integer): string;
begin
  Result := FStateMachineStack.GetValueByIndex(Index);
end;

procedure TXLocaleTable.SetValueByIndex(Index: Integer; const S: string);
begin
  FStateMachineStack.SetValueByIndex(Index, S);
end;

function TXLocaleTable.IndexOfKey(const S: string): Integer;
begin
  Result := FStateMachineStack.IndexOfName(S);
end;

procedure TXLocaleTable.Delete(Index: Integer);
begin
  FStateMachineStack.Delete(Index);
end;

procedure TXLocaleTable.Swap(Index, Index2: Integer);
begin
  FStateMachineStack.Swap(Index, Index2);
end;

procedure TXLocaleTable.LoadFromTXTFile(const FileName: string; Append: Boolean); {@005F8088}
begin
end;

procedure TXLocaleTable.SaveToTXTFile(const FileName: string); {@005F8234}
begin
end;

constructor TXLocaleTableList.Create; {@005F8350}
begin
end;

destructor TXLocaleTableList.Destroy; {@005F83A8}
begin
end;

function TXLocaleTableList.Add: TXLocaleTable; {@005F83E0}
begin
end;

function TXLocaleTableList.Add(const A0, A1: string): TXLocaleTable; {@005F8454}
begin
end;

procedure TXLocaleTableList.Delete(Index: Integer); {@005F8534}
begin
end;

function TXLocaleTableList.Count: Integer; {@005F8540}
begin
end;

procedure TXLocaleTableList.Clear; {@005F8548}
begin
end;

function TXLocaleTableList.IndexOf(const S: string): Integer; {@005F8554}
begin
end;

function TXLocaleTableList.IndexOfFile(const S: string): Integer; {@005F85A8}
begin
end;

function TXLocaleTableList.Get(Index: Integer): TXLocaleTable; {@005F85FC}
begin
end;

function TXLocaleTableList.GetValues(Index: Integer; const Key: string; UseTags: Boolean): string; {@005F8610}
begin
end;

function TXLocaleTableList.GetValues(const ID, Key: string; UseTags: Boolean): string; {@005F86B0}
begin
end;

function TXLocaleTableList.IsValueContainsIncludes(const S: string): Boolean;
var
  RegExpr: TRegExpr;
begin
  RegExpr := TRegExpr.Create;
  RegExpr.Expression := '%include\((.*?)\)%';
  Result := RegExpr.Exec(S);
  RegExpr.Free;
end;

function TXLocaleTableList.ExecTags(const S: string): string; {@005F87B0}
begin
end;

function TXLocaleTableList.OptimizeTables: Integer;
var
  I, J, K, L, First: Integer;
  Table, Other: TXLocaleTable;
  Key, Value, OtherValue, Include: string;
begin
  Result := 0;
  for I := 0 to FItems.Count - 1 do
  begin
    Table := Get(I);
    for J := 0 to Table.GetCount - 1 do
    begin
      Key := Table.GetKeyByIndex(J);
      Value := Table.GetValueByIndex(J);
      if (Key <> '') and (Value <> '') and not IsValueContainsIncludes(Value) then
      begin
        First := J + 1;
        for K := I to FItems.Count - 1 do
        begin
          Other := Get(K);
          for L := First to Other.GetCount - 1 do
          begin
            OtherValue := Other.GetValueByIndex(L);
            if SameText(OtherValue, Value) then
            begin
              Include := '%include(' + Table.FID + ';' + Key + ')%';
              Other.SetValueByIndex(L, Include);
              Inc(Result);
            end;
          end;
          First := 0;
        end;
      end;
    end;
  end;
end;

procedure TXLocaleTableList.SaveToTextFile(const S: string);
var
  Parser: TOSWParserEx;
begin
  if S <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(S);
    Parser.Destroy;
  end;
end;

procedure TXLocaleTableList.LoadFromTextFile(const FileName: string); {@005F8C70}
begin
end;

procedure TXLocaleTableList.FromParserStruct(Node: TOSWParserStruct); {@005F8CC8}
begin
end;

procedure TXLocaleTableList.ToParserStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
  Node: TOSWParserStruct;
  Table: TXLocaleTable;
begin
  for I := 0 to Count - 1 do
  begin
    Node := AParserStruct.AddChild('*');
    Table := Get(I);
    Node.WriteAsString('FileName', Table.FFileName);
    Node.WriteAsString('ID', Table.FID);
  end;
end;

end.
