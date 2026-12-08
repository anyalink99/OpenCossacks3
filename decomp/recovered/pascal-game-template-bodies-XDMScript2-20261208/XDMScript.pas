unit XDMScript;

{ The game's script manager (native unit XDMScript: RTTI unit name of TXSerialProcList's TypeInfo 0x70582C and of the
  unit's anonymous dynamic arrays). This revision declares the unit's five classes in their native order (VMTs
  0x7055C8, 0x7056BC, 0x70572C, 0x7057C4, 0x7058A0) and implements nine accepted bodies: the indexed-name parser
  0x706C9C (game-template-bodies-118-20261123), the six script serialization hooks 0x70CDF0..0x70D160
  (pascal-map-state, TScriptContext.BeforeSave .. LoadScripts) and the value initializer/finalizer 0x70D704/0x70D8D4
  (pascal-typed-lifecycle, TContext.InitializeValue/FinalizeValue: call the type's initializer or finalizer function
  with the data, then recurse into the members of a class type and the elements of an array type). TXSerialPostInfo,
  TXSerialProcInfo and TScriptThread are type stubs; TXSerialProcList (parent TPersistentObjectList, size 0x1C = its
  parent's) adds no fields.

  TXDMScript (parent dsManager.TDSManager, InstanceSize 0x100; InitTable: strings at 90, B0, BC..D0), own fields 4C..FF,
  evidenced by the constructor 0x706550 and Destroy 0x7066F8 (round 72) and the routines named per field:
    4C the project, TXProject: the setter 0x705D34; 0x705DCC/0x705E08 call TXProject's published getters (RenderTree
       0x7101F0 and the 0x710258.. group) on it;
    50 the current state machine: 0x70AC58 stores the field 80 machine in it while running a routine; 0x705D38 reads
       the machine's +10;
    54, 5C, 60, 64 persistent object lists (Create: TPersistentObjectList.Create, FOwnsItems := False);
    58 a TAffineVectorList (Create; FClearReleasesMemory := False);
    68 a TStringList (Create);
    6C a Boolean (Create := False; script functions 0x6ACC09.. set and read it);
    70 the parser structure, TOSWParserStruct.Create(nil) (0x8958C4), 74 the active parser structure (Create := 70;
       round 236 reads and sets it);
    78 the script file stream: the script functions 0x60F6FC/0x60F744 store OSWApplicationFileIO's CreateFileStream
       result (GLScene: TStream), Destroy frees it;
    7C the query machine: 0x705E48 creates TXQueryMachine(FProject) (XQueryMachine, parent TOSWUpdateAbleComponent);
       not declared here, so typed as its nearest declarable ancestor TComponent (owner decision B2);
    80 a TXStateMachine (Create);
    84, 88, 8C persistent object lists (Create);
    90 the script text (string; 0x709000 compiles it);
    94 the compiled program: 0x709000 stores TDSManager.Compile's result, a TDSProgram (dsProgram, parent
       TDSTypeCompileBase) - typed as its nearest declarable ancestor TDSTypeCompileBase (B2); its TDSTypeBase list
       getters are called on it;
    98, 9C, A0, A4 TStringLists (Create);
    A8 a second TXStateMachine (0x705C50 creates it), AC its state (0x705C50/0x705CA0: the machine's AddState and
       State[0] results, a TXBaseState descendant TXDWSState; typed TXBaseState);
    B0 the script file name (string; round 224);
    B4 the serial types, created by GetTypes 0x70AE50 as TDSTypeClass.Create (_Unit178, parent TDSTypeCompileBase):
       nearest declarable ancestor TDSTypeCompileBase (B2);
    B8 the serialization procedures, a TXSerialProcList (EnsureCallbacks 0x70DAF8 creates it);
    BC..D0 the names of the six serialization hooks (strings read by 0x7089B8: serialbeforeproc, serialafterproc,
       serialfinalproc, unserialbeforeproc, unserialafterproc, unserialfinalproc);
    D4..E8 the six hook functions: 0x70DB4C stores FindFunction(name) (0x51FC8C, kind 3) and calls TDSFunction's
       argument getters on them (TDSFunction, dsBase);
    EC, F0, F4 the type, library and variable counts (Integers; LoadGlobals 0x70D1F8 reads 4 bytes into each);
    F8, F9 the debug and range-checking options (Booleans read by 0x7089B8: optdebugenabled, optrangechecking);
    FA a Boolean (0x70EA28 sets it; 0x7182A5 reads and clears it); FB is the alignment gap before FC;
    FC a TCriticalSection (0x705C14 creates it on first use; 0x705C3C frees it).
  Names are descriptive except the GLScene type names (no name reaches the image).

  Anonymous TypeInfo: one number per class declaration (TXDMScript `.1`, TXSerialPostInfo `.2`, TXSerialProcInfo `.3`,
  TXSerialProcList `.4`, TScriptThread `.5`), the implementation section `.6`, then the routines' local dynamic arrays
  in source order: `.7` `array of Integer` (0x706B68, the parser's A1/A2), `.8`..`.13` `array of Pointer` (0x70CDD0,
  0x70CE80, 0x70CF30, 0x70CFE0, 0x70D090, 0x70D140: each hook's argument array), `.14`/`.15` `array of
  Pointer` (0x70D6E4, 0x70D8B4: the initializer's and the finalizer's argument array), unit XDMScript.

  Boundaries (owner decision V1): the script call 0x7059F0, the string helpers 0x89AF80/0x89AFC0/0x89B0B8 (OSWUtils),
  the digit test 0x848484 (IDR _Unit354), the range splitter 0x706B88, TXSerialProcList's 0x70EED4 (clears every
  procedure's post data), dsBase's constant lookup 0x51FC74, the callback call 0x7059A8 (code, arguments) and dsBase's
  type routines (see dsBase.pas; the element size is TDSBaseObject's virtual slot 2, owner decision V2); the parser's
  nested resolver 0x706C68 (round 92) binds by its name. Remaining: the unit's other routines and the members of the
  stub classes. Behavior and source-edit tests: pending. }

interface

uses
  Classes, SyncObjs, OSWPersistentClasses, OSWVectorLists, OSWSerializer, XStateMachine, XProject, dsBase,
  dsManager;

type
  TXSerialProcList = class;

  TXDMScript = class(TDSManager)
  private
    FProject: TXProject;                                { 4C }
    FStateMachine: TXStateMachine;                      { 50 }
    FObjectListA: TPersistentObjectList;                 { 54 identifier not evidenced; role from code: a non-owning persistent object list the constructor creates and Destroy frees }
    FPoints: TAffineVectorList;                         { 58 }
    FObjectListB: TPersistentObjectList;                 { 5C identifier not evidenced; role from code: as FObjectListA }
    FObjectListC: TPersistentObjectList;                 { 60 identifier not evidenced; role from code: as FObjectListA }
    FObjectListD: TPersistentObjectList;                 { 64 identifier not evidenced; role from code: as FObjectListA }
    FFoundFiles: TStringList;                            { 68 identifier not evidenced; role from code: 0x70ADA0 passes it to the file search 0x4C36D8 }
    FScriptSwitch: Boolean;                              { 6C identifier not evidenced; role from code: cleared by the constructor, set and read by script functions }
    FParser: TOSWParserStruct;                          { 70 }
    FActiveParser: TOSWParserStruct;                    { 74 }
    FFileStream: TStream;                               { 78 }
    FQueryMachine: TComponent;                          { 7C }
    FRoutineMachine: TXStateMachine;                     { 80 identifier not evidenced; role from code: 0x70AC58 makes it the current machine (50) while a routine runs }
    FLoadedVariables: TPersistentObjectList;             { 84 identifier not evidenced; role from code: LoadGlobal 0x7075F4 adds each created variable }
    FLoadedTypes: TPersistentObjectList;                 { 88 identifier not evidenced; role from code: LoadGlobal and GetOrCreateTypeBase 0x707220 add each created class or array type }
    FLoadedConstants: TPersistentObjectList;             { 8C identifier not evidenced; role from code: LoadGlobal adds each created constant }
    FText: string;                                      { 90 }
    FProgram: TDSTypeCompileBase;                       { 94 }
    FTextLines: TStringList;                             { 98 identifier not evidenced; role from code: 0x709724 fills it after assigning the script text }
    FPrivateObjects: TStringList;                        { 9C identifier not evidenced; role from code: CleanFrameworkInvalidObjects 0x709C28 "unknown private object" }
    FProtectedObjects: TStringList;                      { A0 identifier not evidenced; role from code: CleanFrameworkInvalidObjects "unknown protected object" }
    FSerializedObjects: TStringList;                     { A4 identifier not evidenced; role from code: CleanFrameworkInvalidObjects "unknown serialized object" }
    FOwnMachine: TXStateMachine;                         { A8 identifier not evidenced; role from code: created on first use by 0x705C50 }
    FOwnMachineState: TXBaseState;                       { AC identifier not evidenced; role from code: the state 0x705C50/0x705CA0 add to or take from FOwnMachine }
    FFileName: string;                                  { B0 }
    FSerialTypes: TDSTypeCompileBase;                   { B4 }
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
    FSignaled: Boolean;                                  { FA identifier not evidenced; role from code: 0x70EA28 sets it, 0x7182A5 reads and clears it }
    FLock: TCriticalSection;                            { FC }
  public
    function ParseIndexedName(const S: string; var Name: string; var R: string; var First: Integer): Integer;
    procedure SerialBefore(Stream: TStream);
    procedure SerialAfter(Stream: TStream);
    procedure SerialFinal(Stream: TStream);
    procedure UnserialBefore(Stream: TStream);
    procedure UnserialAfter(Stream: TStream);
    procedure UnserialFinal(Stream: TStream);
    procedure InitializeValue(Value: TDSTypeBase; Data: Pointer);
    procedure FinalizeValue(Value: TDSTypeBase; Data: Pointer);
  end;

  TXSerialPostInfo = class(TObject);

  TXSerialProcInfo = class(TObject);

  TXSerialProcList = class(TPersistentObjectList)
  public
    procedure dep_0070EED4;
  end;

  TScriptThread = class(TThread);

implementation

uses SysUtils, dsTypeArray;

procedure dep_007059F0(Code: Pointer; const Args: array of Pointer); begin end;
procedure dep_007059A8(Code: Pointer; const Args: array of Pointer); begin end;
function dep_0089AF80(const S: string; C: Char): Boolean; begin Result := False; end;
function dep_0089AFC0(const S: string; C, Q: Char): Integer; begin Result := 0; end;
function dep_0089B0B8(const S: string; C, Q: Char; I: Integer): string; begin Result := ''; end;
function dep_00848484(const S: string): Boolean; begin Result := False; end;
procedure dep_00706B88(const S: string; var A, B: string); begin end;

procedure TXSerialProcList.dep_0070EED4; begin end;

function TXDMScript.ParseIndexedName(const S: string; var Name: string; var R: string; var First: Integer): Integer;
var J: Integer; T, U, P, Q: string; A1, A2: array of Integer; C, N, I, K, M, B, E: Integer;
  procedure dep_00706C68(var V: string);
  var O: TDSConstant;
  begin
    if not dep_00848484(V) then
    begin
      O := dep_0051FC74(V);
      if O <> nil then V := O.Text;
    end;
  end;
begin
if dep_0089AF80(S, '[') and (dep_0089AFC0(S, '[', '"') > 1) then
begin
  Name := dep_0089B0B8(S, '[', '"', 0);
  C := dep_0089AFC0(S, '[', '"');
  SetLength(A1, C - 1);
  SetLength(A2, C - 1);
  K := 0;
  for I := 1 to C - 1 do
  begin
    T := dep_0089B0B8(S, '[', '"', I);
    T := StringReplace(T, ']', '', [rfReplaceAll]);
    T := Trim(T);
    if dep_0089AF80(T, ',') then
    begin
      M := dep_0089AFC0(T, ',', '"');
      if M > 1 then
      begin
        SetLength(A1, Length(A1) + M - 1);
        SetLength(A2, Length(A2) + M - 1);
      end;
      for J := 0 to M - 1 do
      begin
        U := dep_0089B0B8(T, ',', '"', J);
        U := Trim(U);
        if not dep_00848484(U) then
        begin
          dep_00706B88(U, P, Q);
          dep_00706C68(P);
          dep_00706C68(Q);
        end
        else
        begin
          P := U;
          Q := U;
        end;
        A1[K] := StrToIntDef(P, 0);
        A2[K] := StrToIntDef(Q, 0);
        Inc(K);
      end;
    end
    else
    begin
        if not dep_00848484(T) then
        begin
          dep_00706B88(T, P, Q);
          dep_00706C68(P);
          dep_00706C68(Q);
        end
        else
        begin
          P := T;
          Q := T;
        end;
        A1[K] := StrToIntDef(P, 0);
        A2[K] := StrToIntDef(Q, 0);
        Inc(K);
    end;
  end;
end
else
begin
  Name := S;
  SetLength(A1, 1);
  SetLength(A2, 1);
  A1[0] := 0;
  A2[0] := 0;
end;
if Length(A2) > 1 then
begin
  R := '';
  for I := 1 to Length(A2) - 1 do
  begin
    B := A2[I];
    E := A1[I];
    if E = B then
    begin
      if R = '' then R := IntToStr(B)
      else R := R + ',' + IntToStr(B);
    end
    else
    begin
      if R = '' then R := IntToStr(E) + '..' + IntToStr(A2[I])
      else R := R + ',' + IntToStr(E) + '..' + IntToStr(A2[I]);
    end;
  end;
  R := Name + '[' + R + ']';
end
else
  R := Name;
First := A1[0];
Result := A2[0];
A1 := nil;
A2 := nil;
end;

procedure TXDMScript.SerialBefore(Stream: TStream);
var
  Args: array of Pointer;
begin
  if (FSerialBefore <> nil) and (FSerialBefore.Address <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := Stream;
    dep_007059F0(FSerialBefore.Address, Args);
  end;
end;

procedure TXDMScript.SerialAfter(Stream: TStream);
var
  Args: array of Pointer;
begin
  if (FSerialAfter <> nil) and (FSerialAfter.Address <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := Stream;
    dep_007059F0(FSerialAfter.Address, Args);
  end;
end;

procedure TXDMScript.SerialFinal(Stream: TStream);
var
  Args: array of Pointer;
begin
  if (FSerialFinal <> nil) and (FSerialFinal.Address <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := Stream;
    dep_007059F0(FSerialFinal.Address, Args);
  end;
end;

procedure TXDMScript.UnserialBefore(Stream: TStream);
var
  Args: array of Pointer;
begin
  if (FUnserialBefore <> nil) and (FUnserialBefore.Address <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := Stream;
    dep_007059F0(FUnserialBefore.Address, Args);
  end;
end;

procedure TXDMScript.UnserialAfter(Stream: TStream);
var
  Args: array of Pointer;
begin
  if (FUnserialAfter <> nil) and (FUnserialAfter.Address <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := Stream;
    dep_007059F0(FUnserialAfter.Address, Args);
  end;
end;

procedure TXDMScript.UnserialFinal(Stream: TStream);
var
  Args: array of Pointer;
begin
  if FSerialProcs <> nil then
    FSerialProcs.dep_0070EED4;
  if (FUnserialFinal <> nil) and (FUnserialFinal.Address <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := Stream;
    dep_007059F0(FUnserialFinal.Address, Args);
  end;
end;


procedure TXDMScript.InitializeValue(Value: TDSTypeBase; Data: Pointer);
var
  F: TDSFunction;
  ItemType: TDSTypeBase;
  I: Integer;
  M: TDSBaseDataObject;
  Args: array of Pointer;
begin
  if (Data <> nil) and (Value <> nil) then
  begin
    F := Value.dep_005202EC;
    if (F <> nil) or dep_0051F2A8(Value) then
    begin
      if (F <> nil) and (F.Address <> nil) then
      begin
        SetLength(Args, 1);
        Args[0] := Data;
        dep_007059A8(F.Address, Args);
      end;
      if dep_0051F2A8(Value) then
        for I := 0 to TDSTypeCompileBase(Value).dep_0051F980 - 1 do
        begin
          M := TDSTypeCompileBase(Value).dep_0051F958(I);
          ItemType := TDSTypeBase(M.DataType);
          if dep_0051F2A8(ItemType) or dep_0051F36C(ItemType) or (ItemType.dep_005202EC <> nil) then
            InitializeValue(ItemType, Pointer(Integer(Data) + Integer(M.Address)));
        end;
    end
    else if dep_0051F36C(Value) then
    begin
      ItemType := Value;
      while dep_0051F36C(ItemType) do
        ItemType := TDSTypeArray(ItemType).ElementType;
      if (ItemType.dep_005202EC <> nil) or dep_0051F2A8(ItemType) then
        for I := 0 to Value.dep_0051FBD0 div ItemType.dep_0051FBD0 - 1 do
          InitializeValue(ItemType, Pointer(Integer(Data) + I * ItemType.dep_0051FBD0));
    end;
  end;
end;

procedure TXDMScript.FinalizeValue(Value: TDSTypeBase; Data: Pointer);
var
  F: TDSFunction;
  ItemType: TDSTypeBase;
  I: Integer;
  M: TDSBaseDataObject;
  Args: array of Pointer;
begin
  if (Data <> nil) and (Value <> nil) then
  begin
    F := Value.dep_005202F8;
    if (F <> nil) or dep_0051F2A8(Value) then
    begin
      if (F <> nil) and (F.Address <> nil) then
      begin
        SetLength(Args, 1);
        Args[0] := Data;
        dep_007059A8(F.Address, Args);
      end;
      if dep_0051F2A8(Value) then
        for I := 0 to TDSTypeCompileBase(Value).dep_0051F980 - 1 do
        begin
          M := TDSTypeCompileBase(Value).dep_0051F958(I);
          ItemType := TDSTypeBase(M.DataType);
          if dep_0051F2A8(ItemType) or dep_0051F36C(ItemType) or (ItemType.dep_005202F8 <> nil) then
            FinalizeValue(ItemType, Pointer(Integer(Data) + Integer(M.Address)));
        end;
    end
    else if dep_0051F36C(Value) then
    begin
      ItemType := Value;
      while dep_0051F36C(ItemType) do
        ItemType := TDSTypeArray(ItemType).ElementType;
      if (ItemType.dep_005202F8 <> nil) or dep_0051F2A8(ItemType) then
        for I := 0 to Value.dep_0051FBD0 div ItemType.dep_0051FBD0 - 1 do
          FinalizeValue(ItemType, Pointer(Integer(Data) + I * ItemType.dep_0051FBD0));
    end;
  end;
end;

end.
