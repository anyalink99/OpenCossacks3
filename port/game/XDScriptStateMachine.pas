unit XDScriptStateMachine;
{$I oc3.inc}

{ Script API of the state machines, variables, arrays, memory and type helpers: the native unit XDScriptStateMachine
  (code 0x006BE510..0x006C57FC). RegisterUnit (0x006BE510) registers 209 native functions with the script unit
  through TDSUnit slot $30 (Sub_0051A78C) with the original declaration strings in the original order; the script
  engine calls each DScript* function (stdcall). Translated from this repository's decomp/ recovery and the
  disassembly of the game binary.
  PORT: script handles are object references kept in a script Integer, exactly as in the 32-bit original. }

interface

uses Classes, SysUtils, dsUnit;

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_006BE510(AUnit: TDSUnit): Boolean; inline;

implementation

uses OC3Random, OC3ScriptMem, OSWVectorTypes, OSWGeometry, OSWPersistentClasses, OSWVectorLists, OSWSerializer, dsBase,
  XDMScript, XProject, XResource, XStateMachine, XStateMachineLibrary, SyncObjs, debug, XGui, XRace, XObjectCollection, XProperty, XGameObject, XGroup, XPlayer, XMap;

function HandleOf(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

function Obj(H: Integer): TObject; inline;
begin
  Result := TObject(PtrInt(H));
end;

function SM(H: Integer): TXStateMachine; inline;
begin
  Result := TXStateMachine(PtrInt(H));
end;

function Script: TXDMScript; inline;
begin
  Result := XDMScript.Sub_00705944;
end;

{ machine by script handle (validated, nil if not a state machine) }
function MachineOf(H: Integer): TXStateMachine; inline;
begin
  Result := TXStateMachine(Script.Sub_00706000(Obj(H)));
end;

function Lib: TXStateMachineLibrary; inline;
begin
  Result := Script.F4C.FMachineLibrary;
end;

{ state by script handle (validated, nil if not a state) }
function StateOf(H: Integer): TXBaseState; inline;
begin
  Result := TXBaseState(Script.Sub_00706048(Obj(H)));
end;

{ the shared loop of StateMachineLibraryFlush/LoadGlobal/ReloadGlobal (0x6C40E4, 0x6C4178, 0x6C422C): uncompile
  every library machine; the running machine keeps its current state }
procedure FlushLibrary;
var
  I, J: Integer;
  M: TXStateMachine;
begin
  for I := 0 to Lib.Sub_0056A934 - 1 do
  begin
    M := Lib.Sub_0056A8A0(I);
    if M <> Script.F50 then
      M.Sub_008639FC
    else
      for J := 0 to M.Sub_00863B54 - 1 do
        if M.Sub_00863AA0(J) <> Script.F50.FCurrentState then
          M.Sub_00863AA0(J).Sub_00864D68;
  end;
end;

{ machine of the state machine property of an object item (0x6C4B64, 0x6C4C04) }
function ObjectItemMachine(O: TXObjectItem): Integer;
begin
  if (O <> nil) and (O.GetProperties <> nil) and (O.GetProperties.FStateMachineProperty <> nil) then
    Result := HandleOf(O.GetProperties.FStateMachineProperty.StateMachine)
  else
    Result := 0;
end;


{ 0x006C3100 }
function DScriptCurrentStateOwner: Integer; stdcall;
begin
  if Script.F50.FCurrentState <> nil then
    Result := HandleOf(Script.F50.FCurrentState.Sub_008647A0)
  else
    Result := 0;
end;

{ 0x006C3124 }
function DScriptCurrentState: AnsiString; stdcall;
begin
  if Script.F50.FCurrentState <> nil then
    Result := Script.F50.FCurrentState.FName
  else
    Result := '';
end;

{ 0x006C315C }
procedure DScriptSwitchTo(const state: AnsiString); stdcall;
begin
  Script.F50.Sub_00863A38(state);
end;

{ 0x006C3174 }
procedure DScriptExecuteState(const state: AnsiString); stdcall;
begin
  Script.F50.Sub_008638E0(state);
end;

{ 0x006C318C }
function DScriptGetValueByName(const name: AnsiString): AnsiString; stdcall;
begin
  Result := Script.F50.Sub_00863FB4(name);
end;

{ 0x006C31A8 }
procedure DScriptSetValueByName(const name: AnsiString; const value: AnsiString); stdcall;
begin
  Script.F50.Sub_00863FD0(name, value);
end;

{ 0x006C31C4 }
function DScriptGetFloatValueByName(const name: AnsiString): Single; stdcall;
begin
  Result := Script.F50.Sub_00863FDC(name);
end;

{ 0x006C31E4 }
procedure DScriptSetFloatValueByName(const name: AnsiString; value: Single); stdcall;
begin
  Script.F50.Sub_00864040(name, value);
end;

{ 0x006C3200 }
function DScriptGetIntValueByName(const name: AnsiString): Integer; stdcall;
begin
  Result := Script.F50.Sub_0086409C(name);
end;

{ 0x006C3218 }
procedure DScriptSetIntValueByName(const name: AnsiString; value: Integer); stdcall;
begin
  Script.F50.Sub_008640F4(name, value);
end;

{ 0x006C3234 }
function DScriptGetValidGameObjectHandle(gohandle: Integer): Boolean; stdcall;
begin
  Result := Script.Sub_00706090(Obj(gohandle)) <> nil;
end;

{ 0x006C3254 }
function DScriptGetBoolValueByName(const name: AnsiString): Boolean; stdcall;
begin
  Result := Script.F50.Sub_0086414C(name);
end;

{ 0x006C326C }
procedure DScriptSetBoolValueByName(const name: AnsiString; value: Boolean); stdcall;
begin
  Script.F50.Sub_008641D8(name, value);
end;

{ 0x006C3288 }
function DScriptGetValueByIndex(index: Integer): AnsiString; stdcall;
begin
  Result := Script.F50.Sub_00864210(index);
end;

{ 0x006C32A4 }
procedure DScriptSetValueByIndex(index: Integer; const value: AnsiString); stdcall;
begin
  Script.F50.Sub_0086422C(index, value);
end;

{ 0x006C32C0 }
function DScriptGetFloatValueByIndex(index: Integer): Single; stdcall;
begin
  Result := Script.F50.Sub_00864238(index);
end;

{ 0x006C32E0 }
procedure DScriptSetFloatValueByIndex(index: Integer; value: Single); stdcall;
begin
  Script.F50.Sub_0086429C(index, value);
end;

{ 0x006C32FC }
function DScriptGetIntValueByIndex(index: Integer): Integer; stdcall;
begin
  Result := Script.F50.Sub_008642F8(index);
end;

{ 0x006C3314 }
procedure DScriptSetIntValueByIndex(index: Integer; value: Integer); stdcall;
begin
  Script.F50.Sub_00864350(index, value);
end;

{ 0x006C3330 }
function DScriptGetBoolValueByIndex(index: Integer): Boolean; stdcall;
begin
  Result := Script.F50.Sub_008643A8(index);
end;

{ 0x006C3348 }
procedure DScriptSetBoolValueByIndex(index: Integer; value: Boolean); stdcall;
begin
  Script.F50.Sub_0086444C(index, value);
end;

{ 0x006C3364 }
procedure DScriptDeleteVariableByIndex(index: Integer); stdcall;
begin
  Script.F50.FStack.Sub_0086581C(index);
end;

{ 0x006C3380 }
function DScriptGetIndexByName(const name: AnsiString): Integer; stdcall;
begin
  Result := Script.F50.FStack.Sub_00865338(name);
end;

{ 0x006C339C }
function DScriptGetNameByIndex(index: Integer): AnsiString; stdcall;
begin
  Result := Script.F50.Sub_00864484(index);
end;

{ 0x006C33B8 }
procedure DScriptSetNameByIndex(index: Integer; const name: AnsiString); stdcall;
begin
  Script.F50.Sub_008644A0(index, name);
end;

{ 0x006C33D4 }
procedure DScriptSetVarsCount(count: Integer); stdcall;
begin
  Script.F50.Sub_008644B8(count);
end;

{ 0x006C33EC }
function DScriptGetVarsCount: Integer; stdcall;
begin
  Result := Script.F50.Sub_008644AC;
end;

{ 0x006C33FC }
procedure DScriptArrayAffineVectorPush(x, y, z: Single); stdcall;
var
  V: TAffineVector;
begin
  V := OSWGeometry.Sub_004A2144(x, y, z);
  Script.F58.Sub_004A9E98(V);
end;

{ 0x006C342C }
procedure DScriptArrayAffineVectorPop(var x: Single; var y: Single; var z: Single); stdcall;
var
  V: TAffineVector;
begin
  V := Script.F58.Sub_004A9EA0;
  x := V[0];
  y := V[1];
  z := V[2];
end;

{ 0x006C3460 }
procedure DScriptArrayAffineVectorSetValueByIndex(index: Integer; x, y, z: Single); stdcall;
var
  V: TAffineVector;
begin
  if (index >= 0) and (index < Script.F58.FCount) then
  begin
    V := OSWGeometry.Sub_004A2144(x, y, z);
    Script.F58.Sub_004A9E64(index, V);
  end;
end;

{ 0x006C34A8 }
procedure DScriptArrayAffineVectorGetValueByIndex(index: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  V: TAffineVector;
begin
  if (index >= 0) and (index < Script.F58.FCount) then
  begin
    V := Script.F58.Sub_004A9D98(index);
    x := V[0];
    y := V[1];
    z := V[2];
  end;
end;

{ 0x006C34F4 }
procedure DScriptArrayAffineVectorSwap(index0, index1: Integer); stdcall;
begin
  if (index0 >= 0) and (index0 < Script.F58.FCount) and (index1 >= 0) and (index1 < Script.F58.FCount) then
    Script.F58.Sub_004A9770(index0, index1);
end;

{ 0x006C3538 }
procedure DScriptArrayAffineVectorSetCount(count: Integer); stdcall;
begin
  Script.F58.Sub_004A95B4(count);
end;

{ 0x006C3550 }
function DScriptArrayAffineVectorGetCount: Integer; stdcall;
begin
  Result := Script.F58.FCount;
end;

{ 0x006C355C }
procedure DScriptArrayAffineVectorClear; stdcall;
begin
  Script.F58.Sub_004A96C4;
end;

{ 0x006C356C }
procedure DScriptArrayAffineVectorDeleteByRange(index0, index1: Integer); stdcall;
begin
  if (index0 >= 0) and (index0 < Script.F58.FCount) and (index1 >= 0) and (index1 < Script.F58.FCount) then
    Script.F58.Sub_004A9728(index0, Cardinal(index1 - index0));
end;

{ 0x006C35B4 }
procedure DScriptArrayAffineVectorDeleteByIndex(index: Integer); stdcall;
begin
  if (index >= 0) and (index < Script.F58.FCount) then
    Script.F58.Sub_004A96E8(index);
end;

{ 0x006C35E0 }
procedure DScriptArrayPushValue(value: Integer); stdcall;
begin
  Script.F54.Sub_0089E558(Obj(value));
end;

{ 0x006C35F8 }
function DScriptArrayPopValue: Integer; stdcall;
begin
  Result := HandleOf(Script.F54.Sub_0089E560);
end;

{ 0x006C3608 }
procedure DScriptArraySetValueByIndex(index: Integer; value: Integer); stdcall;
begin
  if (index >= 0) and (index < Script.F54.Count) then
    Script.F54.Sub_0089E030(index, Obj(value));
end;

{ 0x006C3638 }
function DScriptArrayGetValueByIndex(index: Integer): Integer; stdcall;
begin
  if (index >= 0) and (index < Script.F54.Count) then
    Result := HandleOf(Script.F54.Sub_0089DF30(index))
  else
    Result := 0;
end;

{ 0x006C3668 }
function DScriptArrayGetIndexByValue(value: Integer): Integer; stdcall;
begin
  Result := Script.F54.Sub_0089DF38(Obj(value));
end;

{ 0x006C3680 }
procedure DScriptArraySwapValues(index1: Integer; index2: Integer); stdcall;
begin
  if (index1 >= 0) and (index1 < Script.F54.Count) and (index2 >= 0) and (index2 < Script.F54.Count) then
    Script.F54.Sub_0089DEC0(index1, index2);
end;

{ 0x006C36C4 }
procedure DScriptArraySetDirectCount(count: Integer); stdcall;
begin
  Script.F54.Sub_0089E0F0(count);
end;

{ 0x006C36DC }
procedure DScriptArraySetCount(count: Integer); stdcall;
begin
  if count > Script.F54.Count then
    Script.F54.Sub_0089DDBC(Cardinal(count - Script.F54.Count))
  else
    Script.F54.Sub_0089DE84(count, Cardinal(Script.F54.Count - count));
end;

{ 0x006C3730 }
function DScriptArrayGetCount: Integer; stdcall;
begin
  Result := Script.F54.Count;
end;

{ 0x006C373C }
procedure DScriptArrayClear; stdcall;
begin
  Script.F54.Clear;
end;

{ 0x006C374C }
procedure DScriptArrayDeleteItemsByRange(index1: Integer; index2: Integer); stdcall;
begin
  if (index1 >= 0) and (index1 < Script.F54.Count) and (index2 >= 0) and (index2 < Script.F54.Count) and
    (index2 > index1) then
    Script.F54.Sub_0089DE84(index1, Cardinal(index2 - index1));
end;

{ 0x006C3798 }
procedure DScriptArrayDeleteItemByIndex(index: Integer); stdcall;
begin
  if (index >= 0) and (index < Script.F54.Count) then
    Script.F54.Sub_0089DE54(index);
end;

{ 0x006C37C4 }
procedure DScriptArrayFlip; stdcall;
var
  I: Integer;
  T: TObject;
begin
  if Script.F54.Count > 0 then
    for I := Script.F54.Count div 2 - 1 downto 0 do
    begin
      T := Script.F54.List^[Script.F54.Count - 1 - I];
      Script.F54.List^[Script.F54.Count - 1 - I] := Script.F54.List^[I];
      Script.F54.List^[I] := T;
    end;
end;

{ 0x006C3850 }
procedure DScriptArraySort(grow: Boolean); stdcall;
var
  I, J: Integer;
  T: TObject;
begin
  { PORT: the items are script Integers compared signed (exchange sort, original quirk: grow sorts descending) }
  if Script.F54.Count > 0 then
    if grow then
    begin
      for I := 0 to Script.F54.Count - 2 do
        for J := I + 1 to Script.F54.Count - 1 do
          if HandleOf(Script.F54.List^[I]) < HandleOf(Script.F54.List^[J]) then
          begin
            T := Script.F54.List^[I];
            Script.F54.List^[I] := Script.F54.List^[J];
            Script.F54.List^[J] := T;
          end;
    end
    else
    begin
      for I := 0 to Script.F54.Count - 2 do
        for J := I + 1 to Script.F54.Count - 1 do
          if HandleOf(Script.F54.List^[I]) > HandleOf(Script.F54.List^[J]) then
          begin
            T := Script.F54.List^[I];
            Script.F54.List^[I] := Script.F54.List^[J];
            Script.F54.List^[J] := T;
          end;
    end;
end;

{ 0x006C39B8 }
procedure DScriptClearVariables; stdcall;
begin
  Script.F50.FStack.Sub_00865314;
end;

{ 0x006C39CC }
function DScriptGetValueExistedByIndex(index: Integer): Boolean; stdcall;
begin
  Result := Script.F50.Sub_00864524(index);
end;

{ 0x006C39E4 }
function DScriptGetValueExistedByName(const name: AnsiString): Boolean; stdcall;
begin
  Result := Script.F50.Sub_0086450C(name);
end;

{ 0x006C39FC }
procedure DScriptStateMachineClearVariables(const handle: Integer); stdcall;
var
  M: TXStateMachine;
  Owner: TObject;
begin
  M := SM(handle);
  Owner := M.FField0842;
  M.FStack.Sub_00865314;
  M.FField0842 := Owner;
end;

{ 0x006C3A18 }
procedure DScriptStateMachineClear(const handle: Integer); stdcall;
var
  M: TXStateMachine;
  Owner: TObject;
begin
  M := SM(handle);
  Owner := M.FField0842;
  M.Sub_008628BC;
  M.FField0842 := Owner;
end;

{ 0x006C3A34 }
procedure DScriptStateMachineClearStates(const handle: Integer); stdcall;
var
  M: TXStateMachine;
  Owner: TObject;
begin
  M := SM(handle);
  Owner := M.FField0842;
  M.Sub_008628F4;
  M.FField0842 := Owner;
end;

{ 0x006C3A50 }
procedure DScriptStateMachineStateAdd(const handle: Integer; const state: AnsiString); stdcall;
var
  S: TXDWSState;
begin
  S := TXDWSState.Create;
  S.FName := state;
  SM(handle).Sub_00863B5C(S);
end;

{ 0x006C3A80 }
procedure DScriptStateMachineStateAddCodeLine(const handle: Integer; const state, codeline: AnsiString); stdcall;
var
  S: TXBaseState;
begin
  S := SM(handle).Sub_00863D4C(state);
  if S = nil then
  begin
    S := TXDWSState.Create;
    S.FName := state;
    SM(handle).Sub_00863B5C(S);
  end;
  TXDWSState(S).FCode.Add(codeline);
end;

{ 0x006C3AD0 }
procedure DScriptStateMachineLoadFromFile(const handle: Integer; const filename: AnsiString); stdcall;
var
  M: TXStateMachine;
  Owner: TObject;
begin
  M := SM(handle);
  if M <> nil then
  begin
    Owner := M.FField0842;
    M.Sub_00862854(filename);
    M.FField0842 := Owner;
  end;
end;

{ 0x006C3AF4 }
function DScriptGetStateMachineFileName(const handle: Integer): AnsiString; stdcall;
begin
  if SM(handle) <> nil then
    Result := SM(handle).FFileScript
  else
    Result := '';
end;

{ 0x006C3B1C }
function DScriptStateMachineLibraryGet(const filename: AnsiString): Integer; stdcall;
begin
  Result := HandleOf(Lib.Sub_0056A880(filename));
end;

{ 0x006C3B38 }
function DScriptStateMachineLibraryGetOrAdd(const filename: AnsiString): Integer; stdcall;
begin
  Result := HandleOf(Lib.Sub_0056A838(filename));
end;

{ 0x006C3B54 }
function DScriptStateMachineLibraryGetOrAddExt(const filename: AnsiString; const compile: Boolean; const compilestate: AnsiString): Integer; stdcall;
var
  M: TXStateMachine;
  S: TXBaseState;
begin
  M := Lib.Sub_0056A838(filename);
  if (M <> nil) and compile then
    if compilestate = '' then
      M.Sub_00863A64
    else
    begin
      S := M.Sub_00863D4C(compilestate);
      if (S <> nil) and not S.FCompiled then
        S.Sub_00864C6C;
    end;
  Result := HandleOf(M);
end;

{ 0x006C3BA8 }
function DScriptStateMachineCurrentState(const handle: Integer): AnsiString; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if (M <> nil) and (M.FCurrentState <> nil) then
    Result := M.FCurrentState.FName
  else
    Result := '';
end;

{ 0x006C3BE8 }
procedure DScriptStateMachineSwitchTo(const handle: Integer; const state: AnsiString); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_00863A38(state);
end;

{ 0x006C3C08 }
procedure DScriptStateMachineExecuteState(const handle: Integer; const state: AnsiString; const taghandle: Integer); stdcall;
var
  M: TXStateMachine;
  Owner: TObject;
begin
  M := MachineOf(handle);
  if M <> nil then
  begin
    Owner := M.FField0842;
    M.FField0842 := Obj(taghandle);
    M.Sub_008638E0(state);
    M.FField0842 := Owner;
  end;
end;

{ 0x006C3C3C }
function DScriptStateMachineGetValueByName(const handle: Integer; const name: AnsiString): AnsiString; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    Result := M.Sub_00863FB4(name)
  else
    Result := '';
end;

{ 0x006C3C74 }
procedure DScriptStateMachineSetValueByName(const handle: Integer; const name: AnsiString; const value: AnsiString); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_00863FD0(name, value);
end;

{ 0x006C3C98 }
function DScriptStateMachineGetFloatValueByName(const handle: Integer; const name: AnsiString): Single; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    Result := M.Sub_00863FDC(name)
  else
    Result := 0;
end;

{ 0x006C3CC8 }
procedure DScriptStateMachineSetFloatValueByName(const handle: Integer; const name: AnsiString; value: Single); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_00864040(name, value);
end;

{ 0x006C3CEC }
function DScriptStateMachineGetIntValueByName(const handle: Integer; const name: AnsiString): Integer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    Result := M.Sub_0086409C(name)
  else
    Result := 0;
end;

{ 0x006C3D10 }
procedure DScriptStateMachineSetIntValueByName(const handle: Integer; const name: AnsiString; value: Integer); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_008640F4(name, value);
end;

{ 0x006C3D34 }
function DScriptStateMachineGetBoolValueByName(const handle: Integer; const name: AnsiString): Boolean; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    Result := M.Sub_0086414C(name)
  else
    Result := False;
end;

{ 0x006C3D58 }
procedure DScriptStateMachineSetBoolValueByName(const handle: Integer; const name: AnsiString; value: Boolean); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_008641D8(name, value);
end;

{ 0x006C3D7C }
function DScriptStateMachineGetValueByIndex(const handle: Integer; const index: Integer): AnsiString; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    Result := M.Sub_00864210(index)
  else
    Result := '';
end;

{ 0x006C3DB4 }
procedure DScriptStateMachineSetValueByIndex(const handle: Integer; const index: Integer; const value: AnsiString); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_0086422C(index, value);
end;

{ 0x006C3DD8 }
function DScriptStateMachineGetFloatValueByIndex(const handle: Integer; const index: Integer): Single; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    Result := M.Sub_00864238(index)
  else
    Result := 0;
end;

{ 0x006C3E08 }
procedure DScriptStateMachineSetFloatValueByIndex(const handle: Integer; const index: Integer; value: Single); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_0086429C(index, value);
end;

{ 0x006C3E2C }
function DScriptStateMachineGetIntValueByIndex(const handle: Integer; const index: Integer): Integer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    Result := M.Sub_008642F8(index)
  else
    Result := 0;
end;

{ 0x006C3E50 }
procedure DScriptStateMachineSetIntValueByIndex(const handle: Integer; const index: Integer; value: Integer); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_00864350(index, value);
end;

{ 0x006C3E74 }
function DScriptStateMachineGetBoolValueByIndex(const handle: Integer; const index: Integer): Boolean; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    Result := M.Sub_008643A8(index)
  else
    Result := False;
end;

{ 0x006C3E98 }
procedure DScriptStateMachineSetBoolValueByIndex(const handle: Integer; const index: Integer; value: Boolean); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_0086444C(index, value);
end;

{ 0x006C3EBC }
procedure DScriptStateMachineDeleteVariableByIndex(const handle: Integer; const index: Integer); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.FStack.Sub_0086581C(index);
end;

{ 0x006C3EE0 }
function DScriptStateMachineGetIndexByName(const handle: Integer; const name: AnsiString): Integer; stdcall;
var
  M: TXStateMachine;
begin
  { PORT: the original returns an uninitialized register when the handle is not a machine; 0 here }
  Result := 0;
  M := MachineOf(handle);
  if M <> nil then
    Result := M.FStack.Sub_00865338(name);
end;

{ 0x006C3F0C }
function DScriptStateMachineGetNameByIndex(const handle: Integer; const index: Integer): AnsiString; stdcall;
var
  M: TXStateMachine;
begin
  { the original leaves the result untouched when the handle is not a machine }
  M := MachineOf(handle);
  if M <> nil then
    Result := M.Sub_00864484(index);
end;

{ 0x006C3F38 }
procedure DScriptStateMachineSetNameByIndex(const handle: Integer; const index: Integer; const name: AnsiString); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_008644A0(index, name);
end;

{ 0x006C3F5C }
procedure DScriptStateMachineSetVarsCount(const handle: Integer; const count: Integer); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    M.Sub_008644B8(count);
end;

{ 0x006C3F7C }
function DScriptStateMachineGetVarsCount(const handle: Integer): Integer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    Result := M.Sub_008644AC
  else
    Result := 0;
end;

{ 0x006C3FA0 }
function DScriptStateMachineGetFileScript(const handle: Integer): AnsiString; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(handle);
  if M <> nil then
    Result := M.FFileScript
  else
    Result := '';
end;

{ 0x006C3FD4 }
function DScriptGetCurrentStateMachineHandle: Integer; stdcall;
begin
  Result := HandleOf(Script.F50);
end;

{ 0x006C3FE0 }
function DScriptStateMachineLibraryInstrMD5Checksum: AnsiString; stdcall;
begin
  Result := Script.F4C.Sub_00718068;
end;

{ 0x006C3FF8 }
function DScriptStateMachineLibraryCodeMD5Checksum: AnsiString; stdcall;
begin
  Result := Script.F4C.Sub_00718138;
end;

{ 0x006C4010 }
function DScriptStateMachineLibraryInstrSize: Integer; stdcall;
begin
  Result := Script.F4C.Sub_007181F0;
end;

{ 0x006C4020 }
function DScriptStateMachineLibraryCodeSize: Integer; stdcall;
begin
  Result := Script.F4C.Sub_00718234;
end;

{ 0x006C4030 }
function DScriptStateMachineGlobalInstrSize: Integer; stdcall;
begin
  Result := Script.F4C.Sub_0071827C;
end;

{ 0x006C4040 }
function DScriptStateMachineGlobalCodeSize: Integer; stdcall;
begin
  Result := Script.F4C.Sub_0071828C;
end;

{ 0x006C4050 }
procedure DScriptStateMachineLibraryCompile; stdcall;
var
  I, J: Integer;
  M: TXStateMachine;
begin
  for I := 0 to Lib.Sub_0056A934 - 1 do
  begin
    M := Lib.Sub_0056A8A0(I);
    if M <> Script.F50 then
      M.Sub_00863A64
    else
      for J := 0 to M.Sub_00863B54 - 1 do
        if M.Sub_00863AA0(J) <> Script.F50.FCurrentState then
          M.Sub_00863AA0(J).Sub_00864C6C;
  end;
end;

{ 0x006C40E4 }
procedure DScriptStateMachineLibraryFlush; stdcall;
begin
  FlushLibrary;
end;

{ 0x006C4178 }
procedure DScriptStateMachineLoadGlobal; stdcall;
begin
  FlushLibrary;
  Script.Sub_00707DDC(Script.F4C.FResource.FDMScriptGlobalFileName, True);
end;

{ 0x006C422C }
procedure DScriptStateMachineReloadGlobal; stdcall;
begin
  FlushLibrary;
  Script.Sub_00707DDC(Script.F4C.FResource.FDMScriptGlobalFileName, True);
end;

{ 0x006C42E0 }
procedure DScriptStateMachineGlobalVariablesSaveToParser(const handle: Integer; const justkey: AnsiString; const excludeprivate, addchild: Boolean); stdcall;
var
  P: TOSWParserStruct;
begin
  P := TOSWParserStruct(Script.Sub_0070643C(Obj(handle)));
  if P <> nil then
    Script.Sub_0070A50C(P, justkey, True, excludeprivate, addchild);
end;

{ 0x006C4318 }
procedure DScriptStateMachineGlobalVariablesLoadFromParser(const handle: Integer; const justkey: AnsiString; const excludeprivate, findkey: Boolean); stdcall;
var
  P: TOSWParserStruct;
begin
  P := TOSWParserStruct(Script.Sub_0070643C(Obj(handle)));
  if P <> nil then
    Script.Sub_0070A708(P, justkey, excludeprivate, findkey);
end;

{ 0x006C434C }
procedure DScriptStateMachineGlobalVariablesLoadFromStack(const statemachinehandle: Integer; const keyclass, keyvar: AnsiString); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(statemachinehandle);
  if M <> nil then
    Script.Sub_0070A7F0(M.FStack, keyclass, keyvar);
end;

{ 0x006C437C }
procedure DScriptStateMachineGlobalVariablesSaveToStack(const statemachinehandle: Integer; const keyclass, keyvar: AnsiString); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(statemachinehandle);
  if M <> nil then
    Script.Sub_0070A970(M.FStack, keyclass, keyvar);
end;

{ 0x006C43AC }
function DScriptGetAddrFunction(const func: AnsiString): Integer; stdcall;
var
  F: TDSBaseObject;
begin
  Result := 0;
  if func <> '' then
  begin
    F := Script.Sub_0070E9FC(func);
    if F <> nil then
      Result := Integer(PtrInt(F.FAddress));
  end;
end;

{ 0x006C43D8 }
function DScriptGetAddrGlobal(const keyclass, keyvar: AnsiString): Integer; stdcall;
begin
  Result := Integer(PtrInt(Script.Sub_0070AAF0(keyclass, keyvar)));
end;

{ 0x006C43F0 }
function DScriptGetAddrInteger(var v: Integer): Integer; stdcall;
begin
  Result := Integer(PtrInt(@v));
end;

{ 0x006C43FC }
function DScriptGetAddrFloat(var v: Single): Integer; stdcall;
begin
  Result := Integer(PtrInt(@v));
end;

{ 0x006C4408 }
function DScriptGetAddrString(var v: AnsiString): Integer; stdcall;
begin
  Result := Integer(PtrInt(@v));
end;

{ 0x006C4414 }
function DScriptGetAddrBoolean(var v: Boolean): Integer; stdcall;
begin
  Result := Integer(PtrInt(@v));
end;

{ 0x006C4420 }
function DScriptGetAddrPointer(var v: Pointer): Integer; stdcall;
begin
  Result := Integer(PtrInt(@v));
end;

{ 0x006C442C }
function DScriptGetAddrByte(var v: Byte): Integer; stdcall;
begin
  Result := Integer(PtrInt(@v));
end;

{ 0x006C4438 }
function DScriptGetAddrChar(var v: AnsiChar): Integer; stdcall;
begin
  Result := Integer(PtrInt(@v));
end;

{ 0x006C4444 }
function DScriptGetAddrWord(var v: Word): Integer; stdcall;
begin
  Result := Integer(PtrInt(@v));
end;

{ 0x006C4450 }
function DScriptGetPtrFunction(const func: AnsiString): Pointer; stdcall;
var
  F: TDSBaseObject;
begin
  Result := nil;
  if func <> '' then
  begin
    F := Script.Sub_0070E9FC(func);
    if F <> nil then
      Result := F.FAddress;
  end;
end;

{ 0x006C447C }
function DScriptGetPtrGlobal(const keyclass, keyvar: AnsiString): Pointer; stdcall;
begin
  Result := Script.Sub_0070AB9C(keyclass, keyvar);
end;

{ 0x006C4494 }
function DScriptGetPtrInteger(var v: Integer): Pointer; stdcall;
begin
  Result := @v;
end;

{ 0x006C44A0 }
function DScriptGetPtrFloat(var v: Single): Pointer; stdcall;
begin
  Result := @v;
end;

{ 0x006C44AC }
function DScriptGetPtrString(var v: AnsiString): Pointer; stdcall;
begin
  Result := @v;
end;

{ 0x006C44B8 }
function DScriptGetPtrBoolean(var v: Boolean): Pointer; stdcall;
begin
  Result := @v;
end;

{ 0x006C44C4 }
function DScriptGetPtrPointer(var v: Pointer): Pointer; stdcall;
begin
  Result := @v;
end;

{ 0x006C44D0 }
function DScriptGetPtrByte(var v: Byte): Pointer; stdcall;
begin
  Result := @v;
end;

{ 0x006C44DC }
function DScriptGetPtrChar(var v: AnsiChar): Pointer; stdcall;
begin
  Result := @v;
end;

{ 0x006C44E8 }
function DScriptGetPtrWord(var v: Word): Pointer; stdcall;
begin
  Result := @v;
end;

{ 0x006C44F4 }
function DScriptAddrToPointer(const addr: Integer): Pointer; stdcall;
begin
  Result := Pointer(PtrInt(addr));
end;

{ 0x006C4500 }
function DScriptPointerToAddr(const p: Pointer): Integer; stdcall;
begin
  Result := Integer(PtrInt(p));
end;

{ 0x006C450C }
procedure DScriptGetMem(var p: Pointer; size: Integer); stdcall;
begin
  try
    p := OC3ScriptMem.ScriptGetMem(size);       { PORT: a freed block keeps its contents, as in the original }
  except
  end;
end;

{ 0x006C4548 }
procedure DScriptReallocMem(var p: Pointer; size: Integer); stdcall;
begin
  try
    OC3ScriptMem.ScriptReallocMem(p, size);     { PORT }
  except
  end;
end;

{ 0x006C4584 }
procedure DScriptFreeMem(const p: Pointer); stdcall;
begin
  try
    if p <> nil then
      OC3ScriptMem.ScriptFreeMem(p);            { PORT }
  except
  end;
end;

{ 0x006C45C0 }
procedure DScriptMoveMem(const source: Pointer; var dest: Pointer; count: Integer); stdcall;
begin
  try
    if (source <> nil) and (dest <> nil) and (count > 0) then
      Move(source^, dest^, count);
  except
  end;
end;

{ 0x006C460C }
procedure DScriptFillMem(var p: Pointer; size, val: Integer); stdcall;
begin
  try
    if p <> nil then
      FillChar(p^, size, val);
  except
  end;
end;

{ 0x006C4650 }
function DScriptAssigned(const p: Pointer): Boolean; stdcall;
begin
  Result := p <> nil;
end;

{ 0x006C4660 }
procedure DScriptStateMachineRegisterUnitsToLog(funcs, consts, vars, types: Boolean); stdcall;
var
  L: TDSBaseObjectList;
  U: TDSTypeBase;
  I, J: Integer;
begin
  L := TDSBaseObjectList.Create(nil, True);
  L.Sub_0089DD90(Script);
  for I := 0 to L.Count - 1 do
  begin
    U := TDSTypeBase(L.Sub_0089DF30(I));
    debug.Sub_008CE9BC('---- ' + U.FName + ' ----');
    if funcs then
    begin
      debug.Sub_008CE9BC('---- Function ----');
      for J := 0 to U.Sub_005200B4 - 1 do
        debug.Sub_008CE9BC(U.Sub_0052008C(J).Sub_0051FB9C);
    end;
    if consts then
    begin
      debug.Sub_008CE9BC('---- Constants ----');
      for J := 0 to U.Sub_005200F0 - 1 do
        debug.Sub_008CE9BC(U.Sub_005200C8(J).Sub_0051FB9C);
    end;
    if vars then
    begin
      debug.Sub_008CE9BC('---- Variables ----');
      { PORT: the original calls the TDSUnit variable list on every entry (the only entry is the script manager) }
      for J := 0 to TDSUnit(U).Sub_0051944C - 1 do
        debug.Sub_008CE9BC(TDSUnit(U).Sub_00519424(J).Sub_0051FB9C);
    end;
    if types then
    begin
      debug.Sub_008CE9BC('---- Types ----');
      for J := 0 to U.Sub_0052012C - 1 do
        debug.Sub_008CE9BC(U.Sub_00520104(J).Sub_0051FB9C);
    end;
  end;
  L.Free;
end;

{ 0x006C48CC }
procedure DScriptStateMachineReloadScript(const filescript: AnsiString); stdcall;
begin
  Lib.Sub_0056AA4C(filescript);
end;

{ 0x006C48E8 }
procedure DScriptStateMachineReloadLibrary; stdcall;
begin
  Lib.Sub_0056AA68;
end;

{ 0x006C48FC }
procedure DScriptStateMachineReloadGUI; stdcall;
var
  M: TXStateMachine;
  I: Integer;
begin
  M := TXStateMachine.Create;
  M.Sub_00862854(Script.F4C.Sub_00710248.Sub_0076B7CC);
  if M.Sub_00863B54 <> Script.F4C.Sub_00710248.FStateMachine.Sub_00863B54 then
    Script.F4C.Sub_00710248.FStateMachine.Sub_00862854(Script.F4C.Sub_00710248.Sub_0076B7CC)
  else
    for I := 0 to M.Sub_00863B54 - 1 do
      Script.F4C.Sub_00710248.FStateMachine.Sub_00863AA0(I).Sub_00864850(M.Sub_00863AA0(I));
  M.Free;
end;

{ 0x006C4A0C }
procedure DScriptEvaluateCode(const code: AnsiString); stdcall;
begin
  Script.Sub_0070AC7C(code);
end;

{ 0x006C4A20 }
function DScriptEvaluateFile(const filename: AnsiString): Boolean; stdcall;
begin
  Result := Script.Sub_0070ACA0(filename);
end;

{ 0x006C4A34 }
function DScriptEvaluateCodeThread(const code: AnsiString): Boolean; stdcall;
begin
  Result := Script.Sub_0070AD00(code);
end;

{ 0x006C4A48 }
function DScriptEvaluateFileThread(const filename: AnsiString): Boolean; stdcall;
begin
  Result := Script.Sub_0070AD40(filename);
end;

{ 0x006C4A5C }
procedure DScriptLockThreadAcquire; stdcall;
begin
  if Script.FFC <> nil then
    Script.FFC.Acquire;
end;

{ 0x006C4A7C }
procedure DScriptLockThreadRelease; stdcall;
begin
  if Script.FFC <> nil then
    Script.FFC.Release;
end;

{ 0x006C4A9C }
function DScriptRefreshFileList(const path: AnsiString): Integer; stdcall;
begin
  Result := Script.Sub_0070ADA0(path);
end;

{ 0x006C4AB0 }
function DScriptGetFileListNameByIndex(const index: Integer): AnsiString; stdcall;
begin
  if (index >= 0) and (index < Script.F68.Count) then
    Result := Script.F68[index]
  else
    Result := '';
end;

{ 0x006C4AF0 }
function DScriptStateMachineGetMapSMHandle: Integer; stdcall;
begin
  Result := HandleOf(Script.F4C.FMap.FStateMachine);
end;

{ 0x006C4B00 }
function DScriptStateMachineGetGUISMHandle: Integer; stdcall;
begin
  Result := HandleOf(Script.F4C.Sub_00710248.FStateMachine);
end;

{ 0x006C4B14 }
function DScriptStateMachineGetGrpSMHandle(const racename: AnsiString): Integer; stdcall;
var
  R: TXRace;
begin
  R := Script.F4C.Sub_00710068.Sub_00572DF0(racename);
  if R <> nil then
    Result := HandleOf(R.FGroupsStateMachine)
  else
    Result := 0;
end;

{ 0x006C4B3C }
function DScriptStateMachineGetPlrSMHandle(const racename: AnsiString): Integer; stdcall;
var
  R: TXRace;
begin
  R := Script.F4C.Sub_00710068.Sub_00572DF0(racename);
  if R <> nil then
    Result := HandleOf(R.FGlobalStateMachine)
  else
    Result := 0;
end;

{ 0x006C4B64 }
function DScriptStateMachineGetObjSMHandle(const racename, basename: AnsiString): Integer; stdcall;
begin
  Result := ObjectItemMachine(Script.F4C.Sub_00710068.Sub_00572E40(racename, basename));
end;

{ 0x006C4BB4 }
function DScriptStateMachineGetGrpSMHandleByRaceInd(const raceind: Integer): Integer; stdcall;
var
  R: TXRace;
begin
  R := Script.F4C.Sub_00710068.Sub_00572DDC(raceind);
  if R <> nil then
    Result := HandleOf(R.FGroupsStateMachine)
  else
    Result := 0;
end;

{ 0x006C4BDC }
function DScriptStateMachineGetPlrSMHandleByRaceInd(const raceind: Integer): Integer; stdcall;
var
  R: TXRace;
begin
  R := Script.F4C.Sub_00710068.Sub_00572DDC(raceind);
  if R <> nil then
    Result := HandleOf(R.FGlobalStateMachine)
  else
    Result := 0;
end;

{ 0x006C4C04 }
function DScriptStateMachineGetObjSMHandleByRaceInd(const raceind: Integer; const basename: AnsiString): Integer; stdcall;
var
  R: TXRace;
begin
  R := Script.F4C.Sub_00710068.Sub_00572DDC(raceind);
  if R <> nil then
    Result := ObjectItemMachine(R.Sub_00572B04(basename))
  else
    Result := 0;
end;

{ 0x006C4C64 }
function DScriptStateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if M <> nil then
    Result := HandleOf(M.FField0572)
  else
    Result := 0;
end;

{ 0x006C4C84 }
function DScriptStateMachineGetStateNameByInd(const smhnd, stateind: Integer): AnsiString; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if M <> nil then
    Result := M.Sub_00863E74(stateind)
  else
    Result := '';
end;

{ 0x006C4CBC }
function DScriptStateMachineGetStateIndByName(const smhnd: Integer; const statename: AnsiString): Integer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if M <> nil then
    Result := M.Sub_00863C3C(statename)
  else
    Result := -1;
end;

{ 0x006C4CE4 }
function DScriptStateMachineGetStateHndByInd(const smhnd, stateind: Integer): Integer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if M <> nil then
    Result := HandleOf(M.Sub_00863AA0(stateind))
  else
    Result := 0;
end;

{ 0x006C4D10 }
function DScriptStateMachineGetStateHndByName(const smhnd: Integer; const statename: AnsiString): Integer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if M <> nil then
    Result := HandleOf(M.Sub_00863D4C(statename))
  else
    Result := 0;
end;

{ 0x006C4D3C }
procedure DScriptStateMachineExecuteByInd(const smhnd, stateind: Integer); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if M <> nil then
    M.Sub_00863934(stateind);
end;

{ 0x006C4D5C }
procedure DScriptStateExecuteByHnd(const smhnd, statehnd: Integer); stdcall;
var
  St: TXBaseState;
  M: TXStateMachine;
begin
  St := StateOf(statehnd);
  if St <> nil then
  begin
    M := MachineOf(smhnd);
    if M <> nil then
      St.Sub_00864B74(M);
  end;
end;

{ 0x006C4D94 }
procedure DScriptStateExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer); stdcall;
var
  St: TXBaseState;
  M: TXStateMachine;
begin
  St := StateOf(statehnd);
  if St <> nil then
  begin
    M := MachineOf(smhnd);
    if M <> nil then
      St.Sub_00864BB8(M, Obj(taghandle));
  end;
end;

{ 0x006C4DD0 }
procedure DScriptStateDirectExecuteByHnd(const smhnd, statehnd: Integer); stdcall;
var
  St: TXBaseState;
  M: TXStateMachine;
begin
  St := StateOf(statehnd);
  if St <> nil then
  begin
    M := MachineOf(smhnd);
    if M <> nil then
      St.Sub_00864C08(M);
  end;
end;

{ 0x006C4E08 }
procedure DScriptStateDirectExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer); stdcall;
var
  St: TXBaseState;
  M: TXStateMachine;
begin
  St := StateOf(statehnd);
  if St <> nil then
  begin
    M := MachineOf(smhnd);
    if M <> nil then
      St.Sub_00864C34(M, Obj(taghandle));
  end;
end;

{ 0x006C4E44 }
function DScriptStateMachineGetArgsCount(const smhnd: Integer): Integer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if (M <> nil) and (M.FArgs <> nil) then
    Result := M.FArgs.Sub_00866CF0
  else
    Result := 0;
end;

{ 0x006C4E70 }
function DScriptStateMachineGetArgIndByKey(const smhnd: Integer; const key: AnsiString; const size: Integer): Integer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if (M <> nil) and (M.FArgs <> nil) then
    Result := M.FArgs.Sub_00866D60(key, size)
  else
    Result := -1;
end;

{ 0x006C4EA4 }
function DScriptStateMachineGetArgKeyByInd(const smhnd, argind: Integer): AnsiString; stdcall;
var
  M: TXStateMachine;
  A: TXArgInfo;
begin
  M := MachineOf(smhnd);
  if (M <> nil) and (M.FArgs <> nil) then
  begin
    A := M.FArgs.Sub_00866D3C(argind);
    if A <> nil then
      Result := A.FKey
    else
      Result := '';
  end
  else
    Result := '';
end;

{ 0x006C4EF8 }
procedure DScriptStateMachineGetArgInfoByInd(const smhnd, argind: Integer; var key: AnsiString; var size: Integer; var typ: AnsiString; var enbl: Boolean); stdcall;
var
  M: TXStateMachine;
  A: TXArgInfo;
begin
  M := MachineOf(smhnd);
  if (M <> nil) and (M.FArgs <> nil) then
  begin
    A := M.FArgs.Sub_00866D3C(argind);
    if A <> nil then
    begin
      key := A.FKey;
      size := A.FSize;
      typ := A.FTypeName;
      enbl := A.FActive;
    end
    else
    begin
      key := '';
      size := 0;
      typ := '';
      enbl := False;
    end;
  end
  else
  begin
    key := '';
    size := 0;
    typ := '';
    enbl := False;
  end;
end;

{ 0x006C4F8C }
function DScriptStateMachineGetArgDataByInd(const smhnd, argind: Integer): Pointer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if (M <> nil) and (M.FArgs <> nil) then
    Result := M.FArgs.Sub_00866B98(argind)
  else
    Result := nil;
end;

{ 0x006C4FBC }
procedure DScriptStateMachineSetArgDataByInd(const smhnd, argind: Integer; data: Pointer); stdcall;
var
  M: TXStateMachine;
  A: TXArgInfo;
begin
  M := MachineOf(smhnd);
  if (M <> nil) and (M.FArgs <> nil) then
  begin
    A := M.FArgs.Sub_00866D3C(argind);
    if A <> nil then
      Move(data^, M.FArgs.Sub_00866BB4(argind)^, A.FSize);
  end;
end;

{ 0x006C500C }
function DScriptStateGetArgsCount(const statehnd: Integer): Integer; stdcall;
var
  St: TXBaseState;
begin
  St := StateOf(statehnd);
  if St <> nil then
    Result := TXDWSState(St).Sub_008650D0
  else
    Result := 0;
end;

{ 0x006C5030 }
function DScriptStateGetArgIndByKey(const statehnd: Integer; const key: AnsiString; const size: Integer): Integer; stdcall;
var
  St: TXBaseState;
begin
  St := StateOf(statehnd);
  if St <> nil then
    Result := TXDWSState(St).Sub_008651F4(key, size)
  else
    Result := 0;
end;

{ 0x006C5058 }
function DScriptStateGetArgKeyByInd(const statehnd, argind: Integer): AnsiString; stdcall;
var
  St: TXDWSState;
  A: TXArgInfo;
begin
  St := TXDWSState(StateOf(statehnd));
  if (St <> nil) and (St.Sub_008647A0 <> nil) and (St.Sub_008647A0.FArgs <> nil) and (St.FField0108 <> nil) and
    (argind >= 0) and (argind < St.FField0108.FCount) then
  begin
    A := St.Sub_008647A0.FArgs.Sub_00866D3C(St.FField0108.Sub_004AA618(argind));
    if A <> nil then
      Result := A.FKey
    else
      Result := '';
  end
  else
    Result := '';
end;

{ 0x006C50E8 }
procedure DScriptStateGetArgInfoByInd(const statehnd, argind: Integer; var key: AnsiString; var size: Integer; var typ: AnsiString; var enbl: Boolean); stdcall;
var
  St: TXDWSState;
  A: TXArgInfo;
begin
  St := TXDWSState(StateOf(statehnd));
  if (St <> nil) and (St.Sub_008647A0 <> nil) and (St.Sub_008647A0.FArgs <> nil) and (St.FField0108 <> nil) and
    (argind >= 0) and (argind < St.FField0108.FCount) then
  begin
    A := St.Sub_008647A0.FArgs.Sub_00866D3C(St.FField0108.Sub_004AA618(argind));
    if A <> nil then
    begin
      key := A.FKey;
      size := A.FSize;
      typ := A.FTypeName;
      enbl := A.FActive;
    end
    else
    begin
      key := '';
      size := 0;
      typ := '';
      enbl := False;
    end;
  end
  else
  begin
    key := '';
    size := 0;
    typ := '';
    enbl := False;
  end;
end;

{ 0x006C51C4 }
function DScriptStateGetArgDataByInd(const smhnd, statehnd, argind: Integer): Pointer; stdcall;
var
  St: TXDWSState;
  M: TXStateMachine;
begin
  Result := nil;
  St := TXDWSState(StateOf(statehnd));
  if St <> nil then
  begin
    M := MachineOf(smhnd);
    if (M <> nil) and (M.FArgs <> nil) and (St.FField0108 <> nil) and (argind >= 0) and
      (argind < St.FField0108.FCount) then
      Result := M.FArgs.Sub_00866B98(St.FField0108.Sub_004AA618(argind));
  end;
end;

{ 0x006C5230 }
procedure DScriptStateSetArgDataByInd(const smhnd, statehnd, argind: Integer; data: Pointer); stdcall;
var
  St: TXDWSState;
  M: TXStateMachine;
  A: TXArgInfo;
  K: Integer;
begin
  St := TXDWSState(StateOf(statehnd));
  if St <> nil then
  begin
    M := MachineOf(smhnd);
    if (M <> nil) and (M.FArgs <> nil) and (St.FField0108 <> nil) and (argind >= 0) and
      (argind < St.FField0108.FCount) then
    begin
      K := St.FField0108.Sub_004AA618(argind);
      A := M.FArgs.Sub_00866D3C(K);
      if A <> nil then
        Move(data^, M.FArgs.Sub_00866BB4(K)^, A.FSize);
    end;
  end;
end;

{ 0x006C52B4 }
function DScriptGetStateOwnerStateMachineHandle(const statehnd: Integer): Integer; stdcall;
var
  St: TXBaseState;
begin
  St := StateOf(statehnd);
  if St <> nil then
    Result := HandleOf(St.Sub_008647A0)
  else
    Result := 0;
end;

{ 0x006C52DC }
function DScriptGetGameObjectStateMachineHandle(const gohnd: Integer): Integer; stdcall;
var
  G: TXGameObject;
begin
  G := TXGameObject(Script.Sub_00706090(Obj(gohnd)));
  if G <> nil then
    Result := HandleOf(G.Sub_007C32EC)
  else
    Result := 0;
end;

{ 0x006C5304 }
function DScriptGetGroupStateMachineHandle(const grhnd: Integer): Integer; stdcall;
var
  G: TXGroup;
begin
  G := TXGroup(Script.Sub_007060D8(grhnd));
  if G <> nil then
    Result := HandleOf(G.StateMachine)
  else
    Result := 0;
end;

{ 0x006C5324 }
function DScriptGetPlayerStateMachineHandle(const plhnd: Integer): Integer; stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayer(Script.Sub_00706180(Obj(plhnd)));
  if P <> nil then
    Result := HandleOf(P.FStateMachine)
  else
    Result := 0;
end;

{ 0x006C5344 }
function DScriptGetCurrentStateHandle: Integer; stdcall;
begin
  Result := HandleOf(Script.F50.FCurrentState);
end;

{ 0x006C5350 }
function DScriptGetCurrentStateName: AnsiString; stdcall;
begin
  if Script.F50 <> nil then
    Result := Script.F50.Sub_00863B2C
  else
    Result := '';
end;

{ 0x006C5380 }
function DScriptGetCurrentStateIndex: Integer; stdcall;
begin
  Result := Script.F50.FField0198;
end;

{ 0x006C538C }
function DScriptGetCurrentStateFileName: AnsiString; stdcall;
begin
  if (Script.F50.FCurrentState <> nil) and Script.F50.FCurrentState.Sub_00864888 then
    Result := Script.F50.FCurrentState.FUsedFileName
  else
    Result := Script.F50.FFileScript;
end;

{ 0x006C53E4 }
function DScriptGetCurrentStateMachineFileName: AnsiString; stdcall;
begin
  Result := Script.F50.FFileScript;
end;

{ 0x006C5400 }
function DScriptGetCurrentStateIsUsedFile: Boolean; stdcall;
begin
  if Script.F50.FCurrentState <> nil then
    Result := Script.F50.FCurrentState.Sub_00864888
  else
    Result := False;
end;

{ 0x006C5424 }
function DScriptGetCurrentStateUsedFileName: AnsiString; stdcall;
begin
  if Script.F50.FCurrentState <> nil then
    Result := Script.F50.FCurrentState.FUsedFileName
  else
    Result := '';
end;

{ 0x006C545C }
function DScriptGetTagObjectByStateMachine(const smhnd: Integer): Integer; stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if M <> nil then
    Result := HandleOf(M.FField0842)
  else
    Result := 0;
end;

{ 0x006C547C }
function DScriptCreateTypeBase(const typ: Pointer): Pointer; stdcall;
var
  P: Pointer;
begin
  Script.Sub_0070DA80(TDSTypeBase(typ), P, True, True);
  Result := P;
end;

{ 0x006C549C }
procedure DScriptDestroyTypeBase(const typ: Pointer; var addr: Pointer); stdcall;
begin
  Script.Sub_0070DAD0(TDSTypeBase(typ), addr, True);
end;

{ 0x006C54B8 }
procedure DScriptConstructorTypeBase(const typ, addr: Pointer); stdcall;
begin
  Script.Sub_0070D704(TDSTypeBase(typ), addr);
end;

{ 0x006C54D0 }
procedure DScriptDestructorTypeBase(const typ, addr: Pointer); stdcall;
begin
  Script.Sub_0070D8D4(TDSTypeBase(typ), addr);
end;

{ 0x006C54E8 }
function DScriptGetTypeNameByTypeBase(const typ: Pointer): AnsiString; stdcall;
begin
  if typ <> nil then
    Result := TDSBaseObject(typ).FName
  else
    Result := '';
end;

{ 0x006C5510 }
function DScriptGetTypeBaseByTypeName(const typnam: AnsiString; const findinserialtypes: Boolean): Pointer; stdcall;
begin
  if not findinserialtypes then
    Result := Script.Sub_0051FCB0(typnam)
  else if Script.FB4 <> nil then
    Result := Script.FB4.Sub_0051FCB0(typnam)
  else
    Result := nil;
end;

{ 0x006C5554 }
function DScriptGetStreamSizeTypeBase(const typ, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean): Integer; stdcall;
begin
  Result := Script.Sub_0070B220(TDSTypeBase(typ), addr, nam, Obj(sm), useproc);
end;

{ 0x006C5578 }
procedure DScriptSaveStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean); stdcall;
begin
  Script.Sub_0070B3B4(TStream(Obj(fs)), TDSTypeBase(typ), addr, nam, Obj(sm), useproc);
end;

{ 0x006C55A0 }
procedure DScriptLoadStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean); stdcall;
begin
  Script.Sub_0070BB04(TStream(Obj(fs)), TDSTypeBase(typ), addr, nam, Obj(sm), useproc);
end;

{ 0x006C55C8 }
procedure DScriptMergeStreamTypeBase(const fs: Integer; const typdst, addr: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean; const typsrc: Pointer; const compared: Boolean); stdcall;
begin
  Script.Sub_0070B54C(TStream(Obj(fs)), TDSTypeBase(typsrc), TDSTypeBase(typdst), addr, nam, Obj(sm), useproc, compared);
end;

{ 0x006C55F8 }
procedure DScriptSeekStreamTypeBase(const fs: Integer; const typ: Pointer; const nam: AnsiString; const sm: Integer; useproc: Boolean); stdcall;
begin
  Script.Sub_0070B52C(TStream(Obj(fs)), TDSTypeBase(typ), nam, Obj(sm), useproc);
end;

{ 0x006C561C }
function DScriptIsSameTypeBase(const typ1, typ2: Pointer; const compared: Boolean): Boolean; stdcall;
begin
  Result := Script.Sub_0070D3C4(TDSTypeBase(typ1), TDSTypeBase(typ2), compared);
end;

{ 0x006C5638 }
procedure DScriptAssignDataTypeBase(const typsrc, typdst, addrsrc, addrdst: Pointer; const compared: Boolean); stdcall;
begin
  Script.Sub_0070D4D4(TDSTypeBase(typsrc), TDSTypeBase(typdst), addrsrc, addrdst, compared);
end;

{ 0x006C565C }
procedure DScriptSaveClassToFile(const filename, classname: AnsiString); stdcall;
var
  T: TDSTypeBase;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  T := Script.Sub_0051FCB0(classname);
  if (T <> nil) and (T.FKind = 7) then
  begin
    Parser := TOSWParserEx.Create;
    Node := Parser.Sub_00899DBC(nil, '', '', '');
    Script.Sub_0070C2B4(T, Node);
    Parser.Sub_0089940C(filename);
    Parser.Free;
  end;
end;

{ 0x006C56C0 }
procedure DScriptMachineLibrarySaveSerialsToFile(const filename: AnsiString); stdcall;
begin
  Script.Sub_00705E7C.Sub_0056AD58(filename);
end;

{ 0x006C56DC }
procedure DScriptMachineLibraryToSerialTypes(const clean: Boolean); stdcall;
begin
  Script.Sub_0070BEF0(clean);
end;

{ 0x006C56F0 }
procedure DScriptSerializedToSerialTypes(const clean: Boolean); stdcall;
begin
  Script.Sub_0070BF48(clean);
end;

{ 0x006C5704 }
procedure DScriptCleanSerialTypes; stdcall;
begin
  Script.Sub_0070AEA0;
end;

{ 0x006C5710 }
procedure DScriptArgumentsToSerialTypes(const smhnd: Integer); stdcall;
var
  M: TXStateMachine;
begin
  M := MachineOf(smhnd);
  if M <> nil then
    Script.Sub_0070BE60(M);
end;

{ 0x006C5738 }
procedure DScriptSaveSerialToParser(const parserhnd: Integer; clean: Boolean); stdcall;
begin
  if Script.Sub_0070643C(Obj(parserhnd)) <> nil then
    Script.Sub_0070C6B4(TOSWParserStruct(Obj(parserhnd)), clean);
end;

{ 0x006C5764 }
procedure DScriptLoadSerialFromParser(const parserhnd: Integer; clean: Boolean); stdcall;
begin
  if Script.Sub_0070643C(Obj(parserhnd)) <> nil then
    Script.Sub_0070C4B4(TOSWParserStruct(Obj(parserhnd)), clean);
end;

{ 0x006C5790 }
function DScriptSizeOfSerialTypes: Integer; stdcall;
var
  I, N: Integer;
begin
  N := 0;
  for I := 0 to Script.FB4.Sub_0052012C - 1 do
    Inc(N, Script.Sub_0070AFA0(I).Sub_0051FBD0);
  Result := N;
end;


{ 0x006BE510 }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C(' function CurrentStateOwner(): Integer', @DScriptCurrentStateOwner);
  AUnit.Sub_0051A78C(' function CurrentState(): String', @DScriptCurrentState);
  AUnit.Sub_0051A78C('procedure SwitchTo(const state: String)', @DScriptSwitchTo);
  AUnit.Sub_0051A78C('procedure ExecuteState(const state: String)', @DScriptExecuteState);
  AUnit.Sub_0051A78C(' function GetValueByName(const name: String): String', @DScriptGetValueByName);
  AUnit.Sub_0051A78C('procedure SetValueByName(const name: String; const value: String)', @DScriptSetValueByName);
  AUnit.Sub_0051A78C(' function GetFloatValueByName(const name: String): Float', @DScriptGetFloatValueByName);
  AUnit.Sub_0051A78C('procedure SetFloatValueByName(const name: String; value: Float)', @DScriptSetFloatValueByName);
  AUnit.Sub_0051A78C(' function GetIntValueByName(const name: String): Integer', @DScriptGetIntValueByName);
  AUnit.Sub_0051A78C('procedure SetIntValueByName(const name: String; value: Integer)', @DScriptSetIntValueByName);
  AUnit.Sub_0051A78C(' function GetValidGameObjectHandle(gohandle: Integer): Boolean', @DScriptGetValidGameObjectHandle);
  AUnit.Sub_0051A78C(' function GetBoolValueByName(const name: String): Boolean', @DScriptGetBoolValueByName);
  AUnit.Sub_0051A78C('procedure SetBoolValueByName(const name: String; value: Boolean)', @DScriptSetBoolValueByName);
  AUnit.Sub_0051A78C(' function GetValueByIndex(index: Integer): String', @DScriptGetValueByIndex);
  AUnit.Sub_0051A78C('procedure SetValueByIndex(index: Integer; const value: String)', @DScriptSetValueByIndex);
  AUnit.Sub_0051A78C(' function GetFloatValueByIndex(index: Integer): Float', @DScriptGetFloatValueByIndex);
  AUnit.Sub_0051A78C('procedure SetFloatValueByIndex(index: Integer; value: Float)', @DScriptSetFloatValueByIndex);
  AUnit.Sub_0051A78C(' function GetIntValueByIndex(index: Integer): Integer', @DScriptGetIntValueByIndex);
  AUnit.Sub_0051A78C('procedure SetIntValueByIndex(index: Integer; value: Integer)', @DScriptSetIntValueByIndex);
  AUnit.Sub_0051A78C(' function GetBoolValueByIndex(index: Integer): Boolean', @DScriptGetBoolValueByIndex);
  AUnit.Sub_0051A78C('procedure SetBoolValueByIndex(index: Integer; value: Boolean)', @DScriptSetBoolValueByIndex);
  AUnit.Sub_0051A78C('procedure DeleteVariableByIndex(index: Integer)', @DScriptDeleteVariableByIndex);
  AUnit.Sub_0051A78C(' function GetIndexByName(const name: String): Integer', @DScriptGetIndexByName);
  AUnit.Sub_0051A78C(' function GetNameByIndex(index: Integer): String', @DScriptGetNameByIndex);
  AUnit.Sub_0051A78C('procedure SetNameByIndex(index: Integer; const name: String)', @DScriptSetNameByIndex);
  AUnit.Sub_0051A78C('procedure SetVarsCount(count: Integer)', @DScriptSetVarsCount);
  AUnit.Sub_0051A78C(' function GetVarsCount(): Integer', @DScriptGetVarsCount);
  AUnit.Sub_0051A78C('procedure ArrayAffineVectorPush(x, y, z: Float)', @DScriptArrayAffineVectorPush);
  AUnit.Sub_0051A78C('procedure ArrayAffineVectorPop(var x: Float; var y: Float; var z: Float)', @DScriptArrayAffineVectorPop);
  AUnit.Sub_0051A78C('procedure ArrayAffineVectorSetValueByIndex(index: Integer; x, y, z: Float)', @DScriptArrayAffineVectorSetValueByIndex);
  AUnit.Sub_0051A78C('procedure ArrayAffineVectorGetValueByIndex(index: Integer; var x: Float; var y: Float; var z: Float)', @DScriptArrayAffineVectorGetValueByIndex);
  AUnit.Sub_0051A78C('procedure ArrayAffineVectorSwap(index0, index1: Integer)', @DScriptArrayAffineVectorSwap);
  AUnit.Sub_0051A78C('procedure ArrayAffineVectorSetCount(count: Integer)', @DScriptArrayAffineVectorSetCount);
  AUnit.Sub_0051A78C(' function ArrayAffineVectorGetCount(): Integer', @DScriptArrayAffineVectorGetCount);
  AUnit.Sub_0051A78C('procedure ArrayAffineVectorClear()', @DScriptArrayAffineVectorClear);
  AUnit.Sub_0051A78C('procedure ArrayAffineVectorDeleteByRange(index0, index1: Integer)', @DScriptArrayAffineVectorDeleteByRange);
  AUnit.Sub_0051A78C('procedure ArrayAffineVectorDeleteByIndex(index: Integer)', @DScriptArrayAffineVectorDeleteByIndex);
  AUnit.Sub_0051A78C('procedure ArrayPushValue(value: Integer)', @DScriptArrayPushValue);
  AUnit.Sub_0051A78C(' function ArrayPopValue(): Integer', @DScriptArrayPopValue);
  AUnit.Sub_0051A78C('procedure ArraySetValueByIndex(index: Integer; value: Integer)', @DScriptArraySetValueByIndex);
  AUnit.Sub_0051A78C(' function ArrayGetValueByIndex(index: Integer): Integer', @DScriptArrayGetValueByIndex);
  AUnit.Sub_0051A78C(' function ArrayGetIndexByValue(value: Integer): Integer', @DScriptArrayGetIndexByValue);
  AUnit.Sub_0051A78C('procedure ArraySwapValues(index1: Integer; index2: Integer)', @DScriptArraySwapValues);
  AUnit.Sub_0051A78C('procedure ArraySetDirectCount(count: Integer)', @DScriptArraySetDirectCount);
  AUnit.Sub_0051A78C('procedure ArraySetCount(count: Integer)', @DScriptArraySetCount);
  AUnit.Sub_0051A78C(' function ArrayGetCount(): Integer', @DScriptArrayGetCount);
  AUnit.Sub_0051A78C('procedure ArrayClear()', @DScriptArrayClear);
  AUnit.Sub_0051A78C('procedure ArrayDeleteItemsByRange(index1: Integer; index2: Integer)', @DScriptArrayDeleteItemsByRange);
  AUnit.Sub_0051A78C('procedure ArrayDeleteItemByIndex(index: Integer)', @DScriptArrayDeleteItemByIndex);
  AUnit.Sub_0051A78C('procedure ArrayFlip()', @DScriptArrayFlip);
  AUnit.Sub_0051A78C('procedure ArraySort(grow: Boolean)', @DScriptArraySort);
  AUnit.Sub_0051A78C('procedure ClearVariables()', @DScriptClearVariables);
  AUnit.Sub_0051A78C(' function GetValueExistedByIndex(index: Integer): Boolean', @DScriptGetValueExistedByIndex);
  AUnit.Sub_0051A78C(' function GetValueExistedByName(const name: String): Boolean', @DScriptGetValueExistedByName);
  AUnit.Sub_0051A78C('procedure StateMachineClearVariables(const handle: Integer)', @DScriptStateMachineClearVariables);
  AUnit.Sub_0051A78C('procedure StateMachineClear(const handle: Integer)', @DScriptStateMachineClear);
  AUnit.Sub_0051A78C('procedure StateMachineClearStates(const handle: Integer)', @DScriptStateMachineClearStates);
  AUnit.Sub_0051A78C('procedure StateMachineStateAdd(const handle: Integer; const state: String)', @DScriptStateMachineStateAdd);
  AUnit.Sub_0051A78C('procedure StateMachineStateAddCodeLine(const handle: Integer; const state, codeline: String)', @DScriptStateMachineStateAddCodeLine);
  AUnit.Sub_0051A78C('procedure StateMachineLoadFromFile(const handle: Integer; const filename: String)', @DScriptStateMachineLoadFromFile);
  AUnit.Sub_0051A78C(' function GetStateMachineFileName(const handle: Integer): String', @DScriptGetStateMachineFileName);
  AUnit.Sub_0051A78C(' function StateMachineLibraryGet(const filename: String): Integer', @DScriptStateMachineLibraryGet);
  AUnit.Sub_0051A78C(' function StateMachineLibraryGetOrAdd(const filename: String): Integer', @DScriptStateMachineLibraryGetOrAdd);
  AUnit.Sub_0051A78C(' function StateMachineLibraryGetOrAddExt(const filename: String; const compile: Boolean; const compilestate: String): Integer', @DScriptStateMachineLibraryGetOrAddExt);
  AUnit.Sub_0051A78C(' function StateMachineCurrentState(const handle: Integer): String', @DScriptStateMachineCurrentState);
  AUnit.Sub_0051A78C('procedure StateMachineSwitchTo(const handle: Integer; const state: String)', @DScriptStateMachineSwitchTo);
  AUnit.Sub_0051A78C('procedure StateMachineExecuteState(const handle: Integer; const state: String; const taghandle: Integer)', @DScriptStateMachineExecuteState);
  AUnit.Sub_0051A78C(' function StateMachineGetValueByName(const handle: Integer; const name: String): String', @DScriptStateMachineGetValueByName);
  AUnit.Sub_0051A78C('procedure StateMachineSetValueByName(const handle: Integer; const name: String; const value: String)', @DScriptStateMachineSetValueByName);
  AUnit.Sub_0051A78C(' function StateMachineGetFloatValueByName(const handle: Integer; const name: String): Float', @DScriptStateMachineGetFloatValueByName);
  AUnit.Sub_0051A78C('procedure StateMachineSetFloatValueByName(const handle: Integer; const name: String; value: Float)', @DScriptStateMachineSetFloatValueByName);
  AUnit.Sub_0051A78C(' function StateMachineGetIntValueByName(const handle: Integer; const name: String): Integer', @DScriptStateMachineGetIntValueByName);
  AUnit.Sub_0051A78C('procedure StateMachineSetIntValueByName(const handle: Integer; const name: String; value: Integer)', @DScriptStateMachineSetIntValueByName);
  AUnit.Sub_0051A78C(' function StateMachineGetBoolValueByName(const handle: Integer; const name: String): Boolean', @DScriptStateMachineGetBoolValueByName);
  AUnit.Sub_0051A78C('procedure StateMachineSetBoolValueByName(const handle: Integer; const name: String; value: Boolean)', @DScriptStateMachineSetBoolValueByName);
  AUnit.Sub_0051A78C(' function StateMachineGetValueByIndex(const handle: Integer; const index: Integer): String', @DScriptStateMachineGetValueByIndex);
  AUnit.Sub_0051A78C('procedure StateMachineSetValueByIndex(const handle: Integer; const index: Integer; const value: String)', @DScriptStateMachineSetValueByIndex);
  AUnit.Sub_0051A78C(' function StateMachineGetFloatValueByIndex(const handle: Integer; const index: Integer): Float', @DScriptStateMachineGetFloatValueByIndex);
  AUnit.Sub_0051A78C('procedure StateMachineSetFloatValueByIndex(const handle: Integer; const index: Integer; value: Float)', @DScriptStateMachineSetFloatValueByIndex);
  AUnit.Sub_0051A78C(' function StateMachineGetIntValueByIndex(const handle: Integer; const index: Integer): Integer', @DScriptStateMachineGetIntValueByIndex);
  AUnit.Sub_0051A78C('procedure StateMachineSetIntValueByIndex(const handle: Integer; const index: Integer; value: Integer)', @DScriptStateMachineSetIntValueByIndex);
  AUnit.Sub_0051A78C(' function StateMachineGetBoolValueByIndex(const handle: Integer; const index: Integer): Boolean', @DScriptStateMachineGetBoolValueByIndex);
  AUnit.Sub_0051A78C('procedure StateMachineSetBoolValueByIndex(const handle: Integer; const index: Integer; value: Boolean)', @DScriptStateMachineSetBoolValueByIndex);
  AUnit.Sub_0051A78C('procedure StateMachineDeleteVariableByIndex(const handle: Integer; const index: Integer)', @DScriptStateMachineDeleteVariableByIndex);
  AUnit.Sub_0051A78C(' function StateMachineGetIndexByName(const handle: Integer; const name: String): Integer', @DScriptStateMachineGetIndexByName);
  AUnit.Sub_0051A78C(' function StateMachineGetNameByIndex(const handle: Integer; const index: Integer): String', @DScriptStateMachineGetNameByIndex);
  AUnit.Sub_0051A78C('procedure StateMachineSetNameByIndex(const handle: Integer; const index: Integer; const name: String)', @DScriptStateMachineSetNameByIndex);
  AUnit.Sub_0051A78C('procedure StateMachineSetVarsCount(const handle: Integer; const count: Integer)', @DScriptStateMachineSetVarsCount);
  AUnit.Sub_0051A78C(' function StateMachineGetVarsCount(const handle: Integer): Integer', @DScriptStateMachineGetVarsCount);
  AUnit.Sub_0051A78C(' function StateMachineGetFileScript(const handle: Integer): String', @DScriptStateMachineGetFileScript);
  AUnit.Sub_0051A78C(' function GetCurrentStateMachineHandle(): Integer', @DScriptGetCurrentStateMachineHandle);
  AUnit.Sub_0051A78C(' function StateMachineLibraryInstrMD5Checksum(): string', @DScriptStateMachineLibraryInstrMD5Checksum);
  AUnit.Sub_0051A78C(' function StateMachineLibraryCodeMD5Checksum(): string', @DScriptStateMachineLibraryCodeMD5Checksum);
  AUnit.Sub_0051A78C(' function StateMachineLibraryInstrSize(): Integer', @DScriptStateMachineLibraryInstrSize);
  AUnit.Sub_0051A78C(' function StateMachineLibraryCodeSize(): Integer', @DScriptStateMachineLibraryCodeSize);
  AUnit.Sub_0051A78C(' function StateMachineGlobalInstrSize(): Integer', @DScriptStateMachineGlobalInstrSize);
  AUnit.Sub_0051A78C(' function StateMachineGlobalCodeSize(): Integer', @DScriptStateMachineGlobalCodeSize);
  AUnit.Sub_0051A78C('procedure StateMachineLibraryCompile()', @DScriptStateMachineLibraryCompile);
  AUnit.Sub_0051A78C('procedure StateMachineLibraryFlush()', @DScriptStateMachineLibraryFlush);
  AUnit.Sub_0051A78C('procedure StateMachineLoadGlobal()', @DScriptStateMachineLoadGlobal);
  AUnit.Sub_0051A78C('procedure StateMachineReloadGlobal()', @DScriptStateMachineReloadGlobal);
  AUnit.Sub_0051A78C('procedure StateMachineGlobalVariablesSaveToParser(const handle: Integer; const justkey: String; const excludeprivate, addchild: Boolean)', @DScriptStateMachineGlobalVariablesSaveToParser);
  AUnit.Sub_0051A78C('procedure StateMachineGlobalVariablesLoadFromParser(const handle: Integer; const justkey: String; const excludeprivate, findkey: Boolean)', @DScriptStateMachineGlobalVariablesLoadFromParser);
  AUnit.Sub_0051A78C('procedure StateMachineGlobalVariablesLoadFromStack(const statemachinehandle: Integer; const keyclass, keyvar: String)', @DScriptStateMachineGlobalVariablesLoadFromStack);
  AUnit.Sub_0051A78C('procedure StateMachineGlobalVariablesSaveToStack(const statemachinehandle: Integer; const keyclass, keyvar: String)', @DScriptStateMachineGlobalVariablesSaveToStack);
  AUnit.Sub_0051A78C(' function GetAddrFunction(const func: String): Integer', @DScriptGetAddrFunction);
  AUnit.Sub_0051A78C(' function GetAddrGlobal(const keyclass, keyvar: String): Integer', @DScriptGetAddrGlobal);
  AUnit.Sub_0051A78C(' function GetAddrInteger(var v: Integer): Integer', @DScriptGetAddrInteger);
  AUnit.Sub_0051A78C(' function GetAddrFloat(var v: Float): Integer', @DScriptGetAddrFloat);
  AUnit.Sub_0051A78C(' function GetAddrString(var v: String): Integer', @DScriptGetAddrString);
  AUnit.Sub_0051A78C(' function GetAddrBoolean(var v: Boolean): Integer', @DScriptGetAddrBoolean);
  AUnit.Sub_0051A78C(' function GetAddrPointer(var v: Pointer): Integer', @DScriptGetAddrPointer);
  AUnit.Sub_0051A78C(' function GetAddrByte(var v: Byte): Integer', @DScriptGetAddrByte);
  AUnit.Sub_0051A78C(' function GetAddrChar(var v: Char): Integer', @DScriptGetAddrChar);
  AUnit.Sub_0051A78C(' function GetAddrWord(var v: Word): Integer', @DScriptGetAddrWord);
  AUnit.Sub_0051A78C(' function GetPtrFunction(const func: String): Pointer', @DScriptGetPtrFunction);
  AUnit.Sub_0051A78C(' function GetPtrGlobal(const keyclass, keyvar: String): Pointer', @DScriptGetPtrGlobal);
  AUnit.Sub_0051A78C(' function GetPtrInteger(var v: Integer): Pointer', @DScriptGetPtrInteger);
  AUnit.Sub_0051A78C(' function GetPtrFloat(var v: Float): Pointer', @DScriptGetPtrFloat);
  AUnit.Sub_0051A78C(' function GetPtrString(var v: String): Pointer', @DScriptGetPtrString);
  AUnit.Sub_0051A78C(' function GetPtrBoolean(var v: Boolean): Pointer', @DScriptGetPtrBoolean);
  AUnit.Sub_0051A78C(' function GetPtrPointer(var v: Pointer): Pointer', @DScriptGetPtrPointer);
  AUnit.Sub_0051A78C(' function GetPtrByte(var v: Byte): Pointer', @DScriptGetPtrByte);
  AUnit.Sub_0051A78C(' function GetPtrChar(var v: Char): Pointer', @DScriptGetPtrChar);
  AUnit.Sub_0051A78C(' function GetPtrWord(var v: Word): Pointer', @DScriptGetPtrWord);
  AUnit.Sub_0051A78C(' function AddrToPointer(const addr: Integer): Pointer', @DScriptAddrToPointer);
  AUnit.Sub_0051A78C(' function PointerToAddr(const p: Pointer): Integer', @DScriptPointerToAddr);
  AUnit.Sub_0051A78C('procedure GetMem(var p: Pointer; size: Integer)', @DScriptGetMem);
  AUnit.Sub_0051A78C('procedure ReallocMem(var p: Pointer; size: Integer)', @DScriptReallocMem);
  AUnit.Sub_0051A78C('procedure FreeMem(const p: Pointer)', @DScriptFreeMem);
  AUnit.Sub_0051A78C('procedure MoveMem(const source: Pointer; var dest: Pointer; count: Integer)', @DScriptMoveMem);
  AUnit.Sub_0051A78C('procedure FillMem(var p: Pointer; size, val: Integer)', @DScriptFillMem);
  AUnit.Sub_0051A78C(' function Assigned(const p: Pointer): Boolean', @DScriptAssigned);
  AUnit.Sub_0051A78C('procedure StateMachineRegisterUnitsToLog(funcs, consts, vars, types: Boolean)', @DScriptStateMachineRegisterUnitsToLog);
  AUnit.Sub_0051A78C('procedure StateMachineReloadScript(const filescript: String)', @DScriptStateMachineReloadScript);
  AUnit.Sub_0051A78C('procedure StateMachineReloadLibrary', @DScriptStateMachineReloadLibrary);
  AUnit.Sub_0051A78C('procedure StateMachineReloadGUI', @DScriptStateMachineReloadGUI);
  AUnit.Sub_0051A78C('procedure EvaluateCode(const code: String)', @DScriptEvaluateCode);
  AUnit.Sub_0051A78C(' function EvaluateFile(const filename: String): Boolean', @DScriptEvaluateFile);
  AUnit.Sub_0051A78C(' function EvaluateCodeThread(const code: String): Boolean', @DScriptEvaluateCodeThread);
  AUnit.Sub_0051A78C(' function EvaluateFileThread(const filename: String): Boolean', @DScriptEvaluateFileThread);
  AUnit.Sub_0051A78C('procedure LockThreadAcquire', @DScriptLockThreadAcquire);
  AUnit.Sub_0051A78C('procedure LockThreadRelease', @DScriptLockThreadRelease);
  AUnit.Sub_0051A78C(' function RefreshFileList(const path: String): Integer', @DScriptRefreshFileList);
  AUnit.Sub_0051A78C(' function GetFileListNameByIndex(const index: Integer): String', @DScriptGetFileListNameByIndex);
  AUnit.Sub_0051A78C(' function StateMachineGetMapSMHandle: Integer', @DScriptStateMachineGetMapSMHandle);
  AUnit.Sub_0051A78C(' function StateMachineGetGUISMHandle: Integer', @DScriptStateMachineGetGUISMHandle);
  AUnit.Sub_0051A78C(' function StateMachineGetGrpSMHandle(const racename: String): Integer', @DScriptStateMachineGetGrpSMHandle);
  AUnit.Sub_0051A78C(' function StateMachineGetPlrSMHandle(const racename: String): Integer', @DScriptStateMachineGetPlrSMHandle);
  AUnit.Sub_0051A78C(' function StateMachineGetObjSMHandle(const racename, basename: String): Integer', @DScriptStateMachineGetObjSMHandle);
  AUnit.Sub_0051A78C(' function StateMachineGetGrpSMHandleByRaceInd(const raceind: Integer): Integer', @DScriptStateMachineGetGrpSMHandleByRaceInd);
  AUnit.Sub_0051A78C(' function StateMachineGetPlrSMHandleByRaceInd(const raceind: Integer): Integer', @DScriptStateMachineGetPlrSMHandleByRaceInd);
  AUnit.Sub_0051A78C(' function StateMachineGetObjSMHandleByRaceInd(const raceind: Integer; const basename: String): Integer', @DScriptStateMachineGetObjSMHandleByRaceInd);
  AUnit.Sub_0051A78C(' function StateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer', @DScriptStateMachineGetOwnerHndByHandle);
  AUnit.Sub_0051A78C(' function StateMachineGetStateNameByInd(const smhnd, stateind: Integer): String', @DScriptStateMachineGetStateNameByInd);
  AUnit.Sub_0051A78C(' function StateMachineGetStateIndByName(const smhnd: Integer; const statename: String): Integer', @DScriptStateMachineGetStateIndByName);
  AUnit.Sub_0051A78C(' function StateMachineGetStateHndByInd(const smhnd, stateind: Integer): Integer', @DScriptStateMachineGetStateHndByInd);
  AUnit.Sub_0051A78C(' function StateMachineGetStateHndByName(const smhnd: Integer; const statename: String): Integer', @DScriptStateMachineGetStateHndByName);
  AUnit.Sub_0051A78C('procedure StateMachineExecuteByInd(const smhnd, stateind: Integer)', @DScriptStateMachineExecuteByInd);
  AUnit.Sub_0051A78C('procedure StateExecuteByHnd(const smhnd, statehnd: Integer)', @DScriptStateExecuteByHnd);
  AUnit.Sub_0051A78C('procedure StateExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer)', @DScriptStateExecuteTagByHnd);
  AUnit.Sub_0051A78C('procedure StateDirectExecuteByHnd(const smhnd, statehnd: Integer)', @DScriptStateDirectExecuteByHnd);
  AUnit.Sub_0051A78C('procedure StateDirectExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer)', @DScriptStateDirectExecuteTagByHnd);
  AUnit.Sub_0051A78C(' function StateMachineGetArgsCount(const smhnd: Integer): Integer', @DScriptStateMachineGetArgsCount);
  AUnit.Sub_0051A78C(' function StateMachineGetArgIndByKey(const smhnd: Integer; const key: String; const size: Integer): Integer', @DScriptStateMachineGetArgIndByKey);
  AUnit.Sub_0051A78C(' function StateMachineGetArgKeyByInd(const smhnd, argind: Integer): String', @DScriptStateMachineGetArgKeyByInd);
  AUnit.Sub_0051A78C('procedure StateMachineGetArgInfoByInd(const smhnd, argind: Integer; var key: String; var size: Integer; var typ: String; var enbl: Boolean)', @DScriptStateMachineGetArgInfoByInd);
  AUnit.Sub_0051A78C(' function StateMachineGetArgDataByInd(const smhnd, argind: Integer): Pointer', @DScriptStateMachineGetArgDataByInd);
  AUnit.Sub_0051A78C('procedure StateMachineSetArgDataByInd(const smhnd, argind: Integer; data: Pointer)', @DScriptStateMachineSetArgDataByInd);
  AUnit.Sub_0051A78C(' function StateGetArgsCount(const statehnd: Integer): Integer', @DScriptStateGetArgsCount);
  AUnit.Sub_0051A78C(' function StateGetArgIndByKey(const statehnd: Integer; const key: String; const size: Integer): Integer', @DScriptStateGetArgIndByKey);
  AUnit.Sub_0051A78C(' function StateGetArgKeyByInd(const statehnd, argind: Integer): String', @DScriptStateGetArgKeyByInd);
  AUnit.Sub_0051A78C('procedure StateGetArgInfoByInd(const statehnd, argind: Integer; var key: String; var size: Integer; var typ: String; var enbl: Boolean)', @DScriptStateGetArgInfoByInd);
  AUnit.Sub_0051A78C(' function StateGetArgDataByInd(const smhnd, statehnd, argind: Integer): Pointer', @DScriptStateGetArgDataByInd);
  AUnit.Sub_0051A78C('procedure StateSetArgDataByInd(const smhnd, statehnd, argind: Integer; data: Pointer)', @DScriptStateSetArgDataByInd);
  AUnit.Sub_0051A78C(' function GetStateOwnerStateMachineHandle(const statehnd: Integer): Integer', @DScriptGetStateOwnerStateMachineHandle);
  AUnit.Sub_0051A78C(' function GetGameObjectStateMachineHandle(const gohnd: Integer): Integer', @DScriptGetGameObjectStateMachineHandle);
  AUnit.Sub_0051A78C(' function GetGroupStateMachineHandle(const grhnd: Integer): Integer', @DScriptGetGroupStateMachineHandle);
  AUnit.Sub_0051A78C(' function GetPlayerStateMachineHandle(const plhnd: Integer): Integer', @DScriptGetPlayerStateMachineHandle);
  AUnit.Sub_0051A78C(' function GetCurrentStateHandle: Integer', @DScriptGetCurrentStateHandle);
  AUnit.Sub_0051A78C(' function GetCurrentStateName: String', @DScriptGetCurrentStateName);
  AUnit.Sub_0051A78C(' function GetCurrentStateIndex: Integer', @DScriptGetCurrentStateIndex);
  AUnit.Sub_0051A78C(' function GetCurrentStateFileName: String', @DScriptGetCurrentStateFileName);
  AUnit.Sub_0051A78C(' function GetCurrentStateMachineFileName: String', @DScriptGetCurrentStateMachineFileName);
  AUnit.Sub_0051A78C(' function GetCurrentStateIsUsedFile: Boolean', @DScriptGetCurrentStateIsUsedFile);
  AUnit.Sub_0051A78C(' function GetCurrentStateUsedFileName: String', @DScriptGetCurrentStateUsedFileName);
  AUnit.Sub_0051A78C(' function GetTagObjectByStateMachine(const smhnd: Integer): Integer', @DScriptGetTagObjectByStateMachine);
  AUnit.Sub_0051A78C(' function CreateTypeBase(const typ: Pointer): Pointer', @DScriptCreateTypeBase);
  AUnit.Sub_0051A78C('procedure DestroyTypeBase(const typ: Pointer; var addr: Pointer)', @DScriptDestroyTypeBase);
  AUnit.Sub_0051A78C('procedure ConstructorTypeBase(const typ, addr: Pointer)', @DScriptConstructorTypeBase);
  AUnit.Sub_0051A78C('procedure DestructorTypeBase(const typ, addr: Pointer)', @DScriptDestructorTypeBase);
  AUnit.Sub_0051A78C(' function GetTypeNameByTypeBase(const typ: Pointer): String', @DScriptGetTypeNameByTypeBase);
  AUnit.Sub_0051A78C(' function GetTypeBaseByTypeName(const typnam: String; const findinserialtypes: Boolean): Pointer', @DScriptGetTypeBaseByTypeName);
  AUnit.Sub_0051A78C(' function GetStreamSizeTypeBase(const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean): Integer', @DScriptGetStreamSizeTypeBase);
  AUnit.Sub_0051A78C('procedure SaveStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean)', @DScriptSaveStreamTypeBase);
  AUnit.Sub_0051A78C('procedure LoadStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean)', @DScriptLoadStreamTypeBase);
  AUnit.Sub_0051A78C('procedure MergeStreamTypeBase(const fs: Integer; const typdst, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean; const typsrc: Pointer; const compared: boolean)', @DScriptMergeStreamTypeBase);
  AUnit.Sub_0051A78C('procedure SeekStreamTypeBase(const fs: Integer; const typ: Pointer; const nam: String; const sm: Integer; useproc: boolean)', @DScriptSeekStreamTypeBase);
  AUnit.Sub_0051A78C(' function DScriptIsSameTypeBase(const typ1, typ2: Pointer; const compared: Boolean): Boolean', @DScriptIsSameTypeBase);
  AUnit.Sub_0051A78C('procedure DScriptAssignDataTypeBase(const typsrc, typdst, addrsrc, addrdst: Pointer; const compared: Boolean)', @DScriptAssignDataTypeBase);
  AUnit.Sub_0051A78C('procedure SaveClassToFile(const filename, classname: String)', @DScriptSaveClassToFile);
  AUnit.Sub_0051A78C('procedure MachineLibrarySaveSerialsToFile(const filename: String)', @DScriptMachineLibrarySaveSerialsToFile);
  AUnit.Sub_0051A78C('procedure MachineLibraryToSerialTypes(const clean: Boolean)', @DScriptMachineLibraryToSerialTypes);
  AUnit.Sub_0051A78C('procedure SerializedToSerialTypes(const clean: Boolean)', @DScriptSerializedToSerialTypes);
  AUnit.Sub_0051A78C('procedure CleanSerialTypes', @DScriptCleanSerialTypes);
  AUnit.Sub_0051A78C('procedure ArgumentsToSerialTypes(const smhnd: Integer)', @DScriptArgumentsToSerialTypes);
  AUnit.Sub_0051A78C('procedure SaveSerialToParser(const parserhnd: Integer; clean: Boolean)', @DScriptSaveSerialToParser);
  AUnit.Sub_0051A78C('procedure LoadSerialFromParser(const parserhnd: Integer; clean: Boolean)', @DScriptLoadSerialFromParser);
  AUnit.Sub_0051A78C(' function SizeOfSerialTypes: Integer', @DScriptSizeOfSerialTypes);
  AUnit.Sub_0051A620('nil=0');
  AUnit.Sub_0051A620('null=0');
  Result := True;
end;

function Sub_006BE510(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

end.
