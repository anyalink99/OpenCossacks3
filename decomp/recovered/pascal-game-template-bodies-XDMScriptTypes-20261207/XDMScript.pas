unit XDMScript;

{ The game's script manager (native unit XDMScript), the part that serves the script globals: TXDMScript's serial
  types 0x70AE50 (save-replay-05, pascal-map-state C3ScriptGlobals.TScriptContext.GetTypes), revised in its real
  unit and class (the class declarations as in the XDMScript revision layer, pascal-game-template-bodies-XDMScript-
  20261204, which implements the unit's other accepted routines). GetSerialTypes creates the serial types on first
  use as TDSTypeClass.Create('', [], nil, 1, nil) (dsTypeClass 0x51D888: name, flags, owner, kind, parent): the
  routine's literal pool 0x70AE84 is the empty flag set []. Field B4 is now typed with that class (TDSTypeClass,
  before: its nearest declarable ancestor TDSTypeCompileBase). Field roles: see the XDMScript revision layer.
  Boundaries (owner decision V1): TDSTypeClass's constructor 0x51D888. Behavior and source-edit tests: pending. }

interface

uses
  Classes, SyncObjs, OSWPersistentClasses, OSWVectorLists, OSWSerializer, XStateMachine, XProject, dsBase,
  dsManager, dsTypeClass;

type
  TXSerialProcList = class;

  TXDMScript = class(TDSManager)
  private
    FProject: TXProject;                                { 4C }
    FStateMachine: TXStateMachine;                      { 50 }
    FList54: TPersistentObjectList;                     { 54 }
    FPoints: TAffineVectorList;                         { 58 }
    FList5C: TPersistentObjectList;                     { 5C }
    FList60: TPersistentObjectList;                     { 60 }
    FList64: TPersistentObjectList;                     { 64 }
    FStrings68: TStringList;                            { 68 }
    FFlag6C: Boolean;                                   { 6C }
    FParser: TOSWParserStruct;                          { 70 }
    FActiveParser: TOSWParserStruct;                    { 74 }
    FFileStream: TStream;                               { 78 }
    FQueryMachine: TComponent;                          { 7C }
    FMachine80: TXStateMachine;                         { 80 }
    FList84: TPersistentObjectList;                     { 84 }
    FList88: TPersistentObjectList;                     { 88 }
    FList8C: TPersistentObjectList;                     { 8C }
    FText: string;                                      { 90 }
    FProgram: TDSTypeCompileBase;                       { 94 }
    FStrings98: TStringList;                            { 98 }
    FStrings9C: TStringList;                            { 9C }
    FStringsA0: TStringList;                            { A0 }
    FStringsA4: TStringList;                            { A4 }
    FMachineA8: TXStateMachine;                         { A8 }
    FStateAC: TXBaseState;                              { AC }
    FFileName: string;                                  { B0 }
    FSerialTypes: TDSTypeClass;                         { B4 }
    FSerialProcs: TXSerialProcList;                     { B8 }
    FSerialBeforeName: string;                          { BC }
    FSerialAfterName: string;                           { C0 }
    FSerialFinalName: string;                           { C4 }
    FUnserialBeforeName: string;                        { C8 }
    FUnserialAfterName: string;                         { CC }
    FUnserialFinalName: string;                         { D0 }
    FSerialBefore: TDSFunction;                         { D4 }
    FSerialAfter: TDSFunction;                          { D8 }
    FSerialFinal: TDSFunction;                          { DC }
    FUnserialBefore: TDSFunction;                       { E0 }
    FUnserialAfter: TDSFunction;                        { E4 }
    FUnserialFinal: TDSFunction;                        { E8 }
    FTypeCount: Integer;                                { EC }
    FLibraryCount: Integer;                             { F0 }
    FVariableCount: Integer;                            { F4 }
    FDebugEnabled: Boolean;                             { F8 }
    FRangeChecking: Boolean;                            { F9 }
    FFlagFA: Boolean;                                   { FA }
    FLock: TCriticalSection;                            { FC }
  public
    function GetSerialTypes: TDSTypeClass;
  end;

  TXSerialPostInfo = class(TObject);

  TXSerialProcInfo = class(TObject);

  TXSerialProcList = class(TPersistentObjectList)
  public
    procedure dep_0070EED4;
  end;

  TScriptThread = class(TThread);

implementation

procedure TXSerialProcList.dep_0070EED4; begin end;

function TXDMScript.GetSerialTypes: TDSTypeClass;
begin
  if FSerialTypes = nil then
    FSerialTypes := TDSTypeClass.dep_0051D888('', [], nil, 1, nil);
  Result := FSerialTypes;
end;

end.
