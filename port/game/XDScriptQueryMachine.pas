unit XDScriptQueryMachine;
{$I oc3.inc}
{$GOTO ON}

{ Script API handlers of the native unit XDScriptQueryMachine: stdcall callbacks registered with the DMScript compiler.
  Translated from this repository's decomp/ recovery; native callees are called by their real names or as
  Sub_<VA> where the native map has no name. }

interface

uses SysUtils, Classes, OSWVectorTypes, dsUnit;

procedure RegisterQueryMachine(Script: TDSUnit);
procedure Sub_006E0900(Script: TDSUnit); inline;

implementation

uses OSWSerializer, XDMScript, XQueryMachine;

{ $006E5DBC }
procedure QueryMachineSaveRuntimeToParserFile(const filename:AnsiString;states:Boolean;variables:Boolean;queries:Boolean;custom:Boolean;quest:Boolean);stdcall;
begin
 TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E40E8(filename, states, variables, queries, custom, quest);
 ;
end;

{ $006E5DE8 }
procedure Sub_006E5DE8; stdcall;
begin
  // PORT: body missing (no carrier body)
end;

{ $006E5E14 }
procedure QueryMachineDestroy();stdcall;
begin

 Sub_00705944.Sub_00705E8C;
end;

{ $006E5E20 }
procedure QueryMachineSaveToParserFile(const filename:AnsiString);stdcall;
begin

 TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E3518(filename);
end;

{ $006E5E3C }
procedure QueryMachineLoadFromParserFile(const filename:AnsiString);stdcall;
begin

 TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E3574(filename);
end;

{ $006E5E58 }
procedure QueryMachineCustomSaveToParserFile(const filename:AnsiString);stdcall;
begin

 TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E36E4(filename);
end;

{ $006E5E74 }
procedure QueryMachineCustomLoadFromParserFile(const filename:AnsiString);stdcall;
begin

 Sub_005E37F8(Sub_00705944.Sub_00705E48, filename);
end;

{ $006E5E90 }
function QueryMachineCustomQueryLast():Integer;stdcall;
begin

 Result := TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E3620;
end;

{ $006E5EA0 }
function QueryMachineCustomQueryGet(const id:AnsiString):Integer;stdcall;
begin

 Result := Sub_005E3640(Sub_00705944.Sub_00705E48, id);
end;

{ $006E5EBC }
procedure QueryMachineCustomQueryDelete(const id:AnsiString);stdcall;
begin

 TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E364C(id);
end;

{ $006E5ED8 }
procedure QueryMachineCustomQueryDeleteLast();stdcall;
begin

 TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E366C;
end;

{ $006E5EE8 }
function QueryMachineCustomQueryCreate(const id:AnsiString):Integer;stdcall;
begin

 Result := TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E3694(id);
end;

{ $006E5F04 }
procedure QueryMachineCustomQueriesClear();stdcall;
begin

 Sub_005E36CC(Sub_00705944.Sub_00705E48);
end;

{ $006E5F14 }
function QueryMachineCustomQueriesCount():Integer;stdcall;
begin

 Result := Sub_005E36D8(Sub_00705944.Sub_00705E48);
end;

{ $006E5F24 }
function QueryMachineGetStateMachineHandle():Integer;stdcall;
begin
  // PORT: not ported yet: field +$30 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E5F34 }
procedure Sub_006E5F34(P8, PC, P10: Integer); stdcall;
var
  X: Pointer;
begin
  X := Sub_00895358(G008F792C,  7,  P10,  0);
  X := X; X := X;
  if Sub_00705944.Sub_00705FB8(PC) <> 0 then
    TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E2AE0(P8,  PC,  X)
  else if Sub_00705944.Sub_00705F70(PC) <> 0 then
    TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E2AE0(P8,  PC,  X)
  else
    TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E2AE0(P8,  0,  X);
end;

{ $006E5FC0 }
function QueryMachineIsResultHandle(handle:Integer):Boolean;stdcall;
begin

 Result := (Sub_00705944.Sub_00705F70(handle)<>nil);
end;

{ $006E5FDC }
function QueryMachineIsQueryHandle(handle:Integer):Boolean;stdcall;
begin

 Result := (Sub_00705944.Sub_00705FB8(handle)<>nil);
end;

{ $006E5FF8 }
function QueryMachineIsExecutedEvent():Boolean;stdcall;
begin
  // PORT: not ported yet: field +$34 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E600C }
function QueryMachineGetExecutedHandle():Integer;stdcall;
begin
  // PORT: not ported yet: field +$34 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E6020 }
function Sub_006E6020: AnsiString; stdcall;
begin
  // PORT: not ported yet: field +$34 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E604C }
function QueryMachineGetOnInitial():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$40 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E6068 }
procedure QueryMachineSetOnInitial(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$40 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E6084 }
function QueryMachineGetOnAfterLoad():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$44 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E60A0 }
procedure QueryMachineSetOnAfterLoad(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$44 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E60BC }
function QueryMachineGetOnBeforeSave():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$48 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E60D8 }
procedure QueryMachineSetOnBeforeSave(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$48 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E60F4 }
function QueryMachineGetCustomOnInitial():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$58 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E6110 }
procedure QueryMachineSetCustomOnInitial(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$58 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E612C }
function QueryMachineGetCustomOnAfterLoad():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$5C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E6148 }
procedure QueryMachineSetCustomOnAfterLoad(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$5C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E6164 }
function QueryMachineGetCustomOnBeforeSave():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$60 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E6180 }
procedure QueryMachineSetCustomOnBeforeSave(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$60 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E619C }
function QueryMachineGetQueriesHandle():Integer;stdcall;
begin
  // PORT: not ported yet: field +$4C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E61AC }
function QueryMachineGetCustomQueriesHandle():Integer;stdcall;
begin
  // PORT: not ported yet: field +$54 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E61BC }
function Sub_006E61BC(A: Pointer): Integer; stdcall;
var
  P: TXQueries;
begin
  P := Sub_00705944.Sub_00705F28(A);
  if P <> nil then Result := Integer(PtrInt(P.Sub_005E25BC)) else Result := 0;
end;

{ $006E61E4 }
procedure QueryMachineQueriesDelete(querieshandle:Integer;index:Integer);stdcall;
var
  Obj: TXQueries;
begin
 Obj := Sub_00705944.Sub_00705F28(querieshandle);
 if Obj<>nil then Sub_005E263C(Obj, index);
end;

{ $006E6204 }
function Sub_006E6204(A, B: Integer): Integer; stdcall;
var
  O: TXQueries;
begin
  O := Sub_00705944.Sub_00705F28(A);
  if O <> nil then Result := Integer(PtrInt(O.Sub_005E2654(B))) else Result := 0;
end;

{ $006E6230 }
function QueryMachineQueriesRemove(querieshandle:Integer;queryhandle:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXQueries;
  Value1: TXQuery;
begin
 Owner0 := Sub_00705944.Sub_00705F28(querieshandle);
 Value1 := Sub_00705944.Sub_00705FB8(queryhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result := Sub_005E26DC(Owner0, Value1);
 goto Branch1;
 Missing:
 Result := -1;
 Branch1:
 ;
end;

{ $006E626C }
function QueryMachineQueriesCount(querieshandle:Integer):Integer;stdcall;
var
  Obj: TXQueries;
begin
 Obj := Sub_00705944.Sub_00705F28(querieshandle);
 if Obj<>nil then Result := Sub_005E26E8(Obj) else Result := 0;
end;

{ $006E6290 }
procedure QueryMachineQueriesClear(querieshandle:Integer);stdcall;
var
  Obj: TXQueries;
begin
 Obj := Sub_00705944.Sub_00705F28(querieshandle);
 if Obj<>nil then Obj.Sub_005E26F0;
end;

{ $006E62B0 }
function QueryMachineQueriesIndexOfByHandle(querieshandle:Integer;queryhandle:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXQueries;
  Value1: TXQuery;
begin
 Owner0 := Sub_00705944.Sub_00705F28(querieshandle);
 Value1 := Sub_00705944.Sub_00705FB8(queryhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result := Sub_005E26FC(Owner0, Value1);
 goto Branch1;
 Missing:
 Result := -1;
 Branch1:
 ;
end;

{ $006E62EC }
function QueryMachineQueriesIndexOfByID(querieshandle:Integer;const cid:AnsiString):Integer;stdcall;
label
  Missing,Branch1;
var
  Value0: TXQueries;
begin
 Value0 := Sub_00705944.Sub_00705F28(querieshandle);
 if (Value0=nil) then goto Missing;
 Result := Value0.Sub_005E2708(cid);
 goto Branch1;
 Missing:
 Result := -1;
 Branch1:
 ;
end;

{ $006E6314 }
function Sub_006E6314(A, B: Integer): Integer; stdcall;
var
  O: TXQueries;
begin
  O := Sub_00705944.Sub_00705F28(A);
  if O <> nil then Result := Integer(PtrInt(O.Sub_005E2750(B))) else Result := 0;
end;

{ $006E6340 }
function Sub_006E6340(A, B: Integer): Integer; stdcall;
var
  O: TXQueries;
begin
  O := Sub_00705944.Sub_00705F28(A);
  if O <> nil then Result := Integer(PtrInt(O.Sub_005E2774(B))) else Result := 0;
end;

{ $006E636C }
function Sub_006E636C(A, B: Integer): Integer; stdcall;
var
  O: TXQueries;
begin
  O := Sub_00705944.Sub_00705F28(A);
  if O <> nil then Result := Integer(PtrInt(O.Sub_005E27C4(B))) else Result := 0;
end;

{ $006E6398 }
function QueryMachineQueryGetQueries(queryhandle:Integer):Integer;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F4 else Result := 0;
end;

{ $006E63B8 }
procedure QueryMachineQueryAssign(queryhandle:Integer;sourcequeryhandle:Integer);stdcall;
label
  Missing;
var
  Owner0: TXQuery;
  Value1: TXQuery;
begin
 Owner0 := Sub_00705944.Sub_00705FB8(queryhandle);
 Value1 := Sub_00705944.Sub_00705FB8(sourcequeryhandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Owner0.Sub_005E1CE0(Value1);
 Missing:
 ;
end;

{ $006E63F0 }
procedure Sub_006E63F0(A: Integer; B: Integer; const C: AnsiString); stdcall;
var
  N: Integer;
  O: TXQuery;
begin
  N := Sub_00895358(G008F792C,  7,  C,  0);
  O := Sub_00705944.Sub_00705FB8(A);
  if O <> nil then O.Sub_005E2470(B,  N);
end;

{ $006E642C }
procedure QueryMachineQueryDoCreateExecute(queryhandle:Integer);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.Sub_005E2494;
end;

{ $006E644C }
procedure QueryMachineQueryDoParserExecute(queryhandle:Integer);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.Sub_005E24D4;
end;

{ $006E646C }
procedure QueryMachineQueryDoCloseExecute(queryhandle:Integer);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.Sub_005E2514;
end;

{ $006E648C }
procedure QueryMachineQueryDoProgressExecute(queryhandle:Integer);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.Sub_005E252C;
end;

{ $006E64AC }
function QueryMachineQueryGetResults(queryhandle:Integer):Integer;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F8 else Result := 0;
end;

{ $006E64CC }
function QueryMachineQueryGetID(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.FC else Result := '';
end;

{ $006E6500 }
procedure QueryMachineQuerySetID(queryhandle:Integer;const cid:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.FC:=cid;
end;

{ $006E6528 }
function QueryMachineQueryGetTable(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F10 else Result := '';
end;

{ $006E655C }
procedure QueryMachineQuerySetTable(queryhandle:Integer;const table:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F10:=table;
end;

{ $006E6584 }
function QueryMachineQueryGetKey(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F14 else Result := '';
end;

{ $006E65B8 }
function QueryMachineQueryGetKeyValue(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.Sub_005E23F0 else Result := '';
end;

{ $006E65EC }
procedure QueryMachineQuerySetKey(queryhandle:Integer;const key:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F14:=key;
end;

{ $006E6614 }
procedure Sub_006E6614; stdcall;
begin
  // PORT: body missing (no carrier body)
end;

{ $006E6634 }
procedure QueryMachineQuerySetClear(queryhandle:Integer;clear:Boolean);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F18:=clear;
end;

{ $006E6654 }
procedure Sub_006E6654; stdcall;
begin
  // PORT: body missing (no carrier body)
end;

{ $006E6674 }
procedure QueryMachineQuerySetHistory(queryhandle:Integer;history:Boolean);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F19:=history;
end;

{ $006E6694 }
function QueryMachineQueryGetIcon(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F1C else Result := '';
end;

{ $006E66C8 }
procedure QueryMachineQuerySetIcon(queryhandle:Integer;const icon:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F1C:=icon;
end;

{ $006E66F0 }
function QueryMachineQueryGetStyle(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F20 else Result := '';
end;

{ $006E6724 }
procedure QueryMachineQuerySetStyle(queryhandle:Integer;const style:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F20:=style;
end;

{ $006E674C }
function QueryMachineQueryGetCaption(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F24 else Result := '';
end;

{ $006E6780 }
function QueryMachineQueryGetCaptionValue(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.Sub_005E2430 else Result := '';
end;

{ $006E67B4 }
procedure QueryMachineQuerySetCaption(queryhandle:Integer;const caption:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F24:=caption;
end;

{ $006E67DC }
function QueryMachineQueryGetBackgroundImage(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F28 else Result := '';
end;

{ $006E6810 }
procedure QueryMachineQuerySetBackgroundImage(queryhandle:Integer;const backgroundimage:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F28:=backgroundimage;
end;

{ $006E6838 }
function QueryMachineQueryGetPriority(queryhandle:Integer):Integer;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F2C else Result := 0;
end;

{ $006E6858 }
procedure QueryMachineQuerySetPriority(queryhandle:Integer;priority:Integer);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F2C:=priority;
end;

{ $006E6878 }
function QueryMachineQueryGetOnCreate(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F30 else Result := '';
end;

{ $006E68AC }
procedure QueryMachineQuerySetOnCreate(queryhandle:Integer;const oncreate:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F30:=oncreate;
end;

{ $006E68D4 }
function QueryMachineQueryGetOnParser(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F34 else Result := '';
end;

{ $006E6908 }
procedure QueryMachineQuerySetOnParser(queryhandle:Integer;const onparser:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F34:=onparser;
end;

{ $006E6930 }
function QueryMachineQueryGetOnClose(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F38 else Result := '';
end;

{ $006E6964 }
procedure QueryMachineQuerySetOnClose(queryhandle:Integer;const onclose:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F38:=onclose;
end;

{ $006E698C }
function QueryMachineQueryGetOnProgress(queryhandle:Integer):AnsiString;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F3C else Result := '';
end;

{ $006E69C0 }
procedure QueryMachineQuerySetOnProgress(queryhandle:Integer;const onprogress:AnsiString);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F3C:=onprogress;
end;

{ $006E69E8 }
function QueryMachineQueryGetEnable(queryhandle:Integer):Boolean;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F40 else Result := False;
end;

{ $006E6A08 }
procedure QueryMachineQuerySetEnable(queryhandle:Integer;enable:Boolean);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F40:=enable;
end;

{ $006E6A28 }
function QueryMachineQueryGetVisible(queryhandle:Integer):Boolean;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F41 else Result := False;
end;

{ $006E6A48 }
procedure QueryMachineQuerySetVisible(queryhandle:Integer;visible:Boolean);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F41:=visible;
end;

{ $006E6A68 }
function QueryMachineQueryGetUnique(queryhandle:Integer):Boolean;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F42 else Result := False;
end;

{ $006E6A88 }
procedure QueryMachineQuerySetUnique(queryhandle:Integer;unique:Boolean);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F42:=unique;
end;

{ $006E6AA8 }
function QueryMachineQueryGetUniqueEnable(queryhandle:Integer):Boolean;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F43 else Result := False;
end;

{ $006E6AC8 }
procedure QueryMachineQuerySetUniqueEnable(queryhandle:Integer;uniqueenable:Boolean);stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Obj.F43:=uniqueenable;
end;

{ $006E6AE8 }
function QueryMachineQueryGetCustomParserHandle(queryhandle:Integer):Integer;stdcall;
var
  Obj: TXQuery;
begin
 Obj := Sub_00705944.Sub_00705FB8(queryhandle);
 if Obj<>nil then Result := Obj.F44 else Result := 0;
end;

{ $006E6B08 }
function QueryMachineResultsGetQuery(resultshandle:Integer):Integer;stdcall;
var
  Obj: TXResults;
begin
 Obj := Sub_00705944.Sub_00705EE0(resultshandle);
 if Obj<>nil then Result := Obj.F8 else Result := 0;
end;

{ $006E6B28 }
procedure QueryMachineResultsAssign(resultshandle:Integer;sourceresultshandle:Integer);stdcall;
label
  Missing;
var
  Owner0: TXResults;
  Value1: TXResults;
begin
 Owner0 := Sub_00705944.Sub_00705EE0(resultshandle);
 Value1 := Sub_00705944.Sub_00705EE0(sourceresultshandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Owner0.Sub_005E1808(Value1);
 Missing:
 ;
end;

{ $006E6B60 }
function Sub_006E6B60(A, B, C: Integer; P: Integer): Integer;
var
  O: TXResults;
begin
  O := Sub_00705944.Sub_00705EE0(P);
  if O <> nil then Result := Integer(PtrInt(O.Sub_005E184C))
  else Result := 0;
end;

{ $006E6B88 }
procedure QueryMachineResultsDelete(resultshandle:Integer;index:Integer);stdcall;
var
  Obj: TXResults;
begin
 Obj := Sub_00705944.Sub_00705EE0(resultshandle);
 if Obj<>nil then Sub_005E18E8(Obj, index);
end;

{ $006E6BA8 }
function Sub_006E6BA8(A, B: Integer): Integer; stdcall;
var
  O: TXResults;
begin
  O := Sub_00705944.Sub_00705EE0(A);
  if O <> nil then Result := Integer(PtrInt(O.Sub_005E1900(B))) else Result := 0;
end;

{ $006E6BD4 }
function QueryMachineResultsRemove(resultshandle:Integer;resulthandle:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXResults;
  Value1: TXResult;
begin
 Owner0 := Sub_00705944.Sub_00705EE0(resultshandle);
 Value1 := Sub_00705944.Sub_00705F70(resulthandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result := Sub_005E19A4(Owner0, Value1);
 goto Branch1;
 Missing:
 Result := -1;
 Branch1:
 ;
end;

{ $006E6C10 }
function QueryMachineResultsCount(resultshandle:Integer):Integer;stdcall;
var
  Obj: TXResults;
begin
 Obj := Sub_00705944.Sub_00705EE0(resultshandle);
 if Obj<>nil then Result := Sub_005E19B0(Obj) else Result := 0;
end;

{ $006E6C34 }
procedure QueryMachineResultsClear(resultshandle:Integer);stdcall;
var
  Obj: TXResults;
begin
 Obj := Sub_00705944.Sub_00705EE0(resultshandle);
 if Obj<>nil then Obj.Sub_005E19B8;
end;

{ $006E6C54 }
function QueryMachineResultsIndexOfByHandle(resultshandle:Integer;resulthandle:Integer):Integer;stdcall;
label
  Missing,Branch1;
var
  Owner0: TXResults;
  Value1: TXResult;
begin
 Owner0 := Sub_00705944.Sub_00705EE0(resultshandle);
 Value1 := Sub_00705944.Sub_00705F70(resulthandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Result := Sub_005E19C4(Owner0, Value1);
 goto Branch1;
 Missing:
 Result := -1;
 Branch1:
 ;
end;

{ $006E6C90 }
function QueryMachineResultsIndexOfByID(resultshandle:Integer;const cid:AnsiString):Integer;stdcall;
label
  Missing,Branch1;
var
  Value0: TXResults;
begin
 Value0 := Sub_00705944.Sub_00705EE0(resultshandle);
 if (Value0=nil) then goto Missing;
 Result := Value0.Sub_005E19D0(cid);
 goto Branch1;
 Missing:
 Result := -1;
 Branch1:
 ;
end;

{ $006E6CB8 }
function Sub_006E6CB8(A, B: Integer): Integer; stdcall;
var
  O: TXResults;
begin
  O := Sub_00705944.Sub_00705EE0(A);
  if O <> nil then Result := Integer(PtrInt(O.Sub_005E1A18(B))) else Result := 0;
end;

{ $006E6CE4 }
function Sub_006E6CE4(A, B: Integer): Integer; stdcall;
var
  O: TXResults;
begin
  O := Sub_00705944.Sub_00705EE0(A);
  if O <> nil then Result := Integer(PtrInt(O.Sub_005E1A3C(B))) else Result := 0;
end;

{ $006E6D10 }
function Sub_006E6D10(A, B: Integer): Integer; stdcall;
var
  O: TXResults;
begin
  O := Sub_00705944.Sub_00705EE0(A);
  if O <> nil then Result := Integer(PtrInt(O.Sub_005E1A8C(B))) else Result := 0;
end;

{ $006E6D3C }
function QueryMachineResultGetResults(resulthandle:Integer):Integer;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F4 else Result := 0;
end;

{ $006E6D5C }
function Sub_006E6D5C(S: Integer): Pointer;
var
  P: TXResult;
begin
  P := Sub_00705944.Sub_00705F70(S);
  if P <> nil then Result := P.Sub_005E16A4 else Result := nil;
end;

{ $006E6D84 }
procedure QueryMachineResultAssign(resulthandle:Integer;sourceresulthandle:Integer);stdcall;
label
  Missing;
var
  Owner0: TXResult;
  Value1: TXResult;
begin
 Owner0 := Sub_00705944.Sub_00705F70(resulthandle);
 Value1 := Sub_00705944.Sub_00705F70(sourceresulthandle);
 if Owner0=nil then goto Missing;
 if (Value1=nil) then goto Missing;
 Owner0.Sub_005E0BA4(Value1);
 Missing:
 ;
end;

{ $006E6DBC }
procedure Sub_006E6DBC(A, B, C: Integer); stdcall;
var
  R: TObject;
  Q: TXResult;
begin
  R := TG(Integer(@G008F792C) * 1).dep_00895358(7, C, 0);
  Q := Sub_00705944.Sub_00705F70(A);
  if Q <> nil then Q.Sub_005E16F4(B,  R);
end;

{ $006E6DF8 }
procedure QueryMachineResultDoParserExecute(resulthandle:Integer);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.Sub_005E1718;
end;

{ $006E6E18 }
procedure QueryMachineResultDoCreateExecute(resulthandle:Integer);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.Sub_005E1730;
end;

{ $006E6E38 }
procedure QueryMachineResultDoSelectExecute(resulthandle:Integer);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.Sub_005E1748;
end;

{ $006E6E58 }
procedure QueryMachineResultDoTargetCollideExecute(resulthandle:Integer);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.Sub_005E1760;
end;

{ $006E6E78 }
procedure QueryMachineResultDoTargetUncollideExecute(resulthandle:Integer);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.Sub_005E1778;
end;

{ $006E6E98 }
function QueryMachineResultGetID(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F8 else Result := '';
end;

{ $006E6ECC }
procedure QueryMachineResultSetID(resulthandle:Integer;const cid:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F8:=cid;
end;

{ $006E6EF4 }
function QueryMachineResultGetTable(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.FC else Result := '';
end;

{ $006E6F28 }
procedure QueryMachineResultSetTable(resulthandle:Integer;const table:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.FC:=table;
end;

{ $006E6F50 }
function QueryMachineResultGetKey(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F10 else Result := '';
end;

{ $006E6F84 }
function QueryMachineResultGetKeyValue(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.Sub_005E16B4 else Result := '';
end;

{ $006E6FB8 }
procedure QueryMachineResultSetKey(resulthandle:Integer;const key:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F10:=key;
end;

{ $006E6FE0 }
function QueryMachineResultGetEnable(resulthandle:Integer):Boolean;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F14 else Result := False;
end;

{ $006E7000 }
procedure QueryMachineResultSetEnable(resulthandle:Integer;enable:Boolean);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F14:=enable;
end;

{ $006E7020 }
function QueryMachineResultGetVisible(resulthandle:Integer):Boolean;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F15 else Result := False;
end;

{ $006E7040 }
procedure QueryMachineResultSetVisible(resulthandle:Integer;visible:Boolean);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F15:=visible;
end;

{ $006E7060 }
function QueryMachineResultGetNextQuery(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F18 else Result := '';
end;

{ $006E7094 }
procedure QueryMachineResultSetNextQuery(resulthandle:Integer;const nextQuery:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F18:=nextQuery;
end;

{ $006E70BC }
function QueryMachineResultGetIcon(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F1C else Result := '';
end;

{ $006E70F0 }
procedure QueryMachineResultSetIcon(resulthandle:Integer;const icon:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F1C:=icon;
end;

{ $006E7118 }
function QueryMachineResultGetStyle(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F20 else Result := '';
end;

{ $006E714C }
procedure QueryMachineResultSetStyle(resulthandle:Integer;const style:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F20:=style;
end;

{ $006E7174 }
function QueryMachineResultGetOnParser(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F24 else Result := '';
end;

{ $006E71A8 }
procedure QueryMachineResultSetOnParser(resulthandle:Integer;const onparser:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F24:=onparser;
end;

{ $006E71D0 }
function QueryMachineResultGetOnCreate(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F28 else Result := '';
end;

{ $006E7204 }
procedure QueryMachineResultSetOnCreate(resulthandle:Integer;const oncreate:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F28:=oncreate;
end;

{ $006E722C }
function QueryMachineResultGetOnSelect(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F2C else Result := '';
end;

{ $006E7260 }
procedure QueryMachineResultSetOnSelect(resulthandle:Integer;const onselect:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F2C:=onselect;
end;

{ $006E7288 }
function QueryMachineResultGetTagInteger(resulthandle:Integer):Integer;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F30 else Result := 0;
end;

{ $006E72A8 }
procedure QueryMachineResultSetTagInteger(resulthandle:Integer;taginteger:Integer);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F30:=taginteger;
end;

{ $006E72C8 }
function QueryMachineResultGetTagString(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F34 else Result := '';
end;

{ $006E72FC }
procedure QueryMachineResultSetTagString(resulthandle:Integer;const tagstring:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F34:=tagstring;
end;

{ $006E7324 }
function QueryMachineResultGetTagFloat(resulthandle:Integer):Single;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F38 else Result := 0.0;
end;

{ $006E7350 }
procedure QueryMachineResultSetTagFloat(resulthandle:Integer;tagfloat:Single);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F38:=tagfloat;
end;

{ $006E7370 }
function QueryMachineResultGetTargetObject(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F3C else Result := '';
end;

{ $006E73A4 }
procedure QueryMachineResultSetTargetObject(resulthandle:Integer;const targetobject:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F3C:=targetobject;
end;

{ $006E73CC }
function QueryMachineResultGetTargetUniqID(resulthandle:Integer):Integer;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F40 else Result := 0;
end;

{ $006E73EC }
procedure QueryMachineResultSetTargetUniqID(resulthandle:Integer;targetuniqid:Integer);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F40:=targetuniqid;
end;

{ $006E740C }
function QueryMachineResultGetTargetPlayerName(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F44 else Result := '';
end;

{ $006E7440 }
procedure QueryMachineResultSetTargetPlayerName(resulthandle:Integer;const targetplayername:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F44:=targetplayername;
end;

{ $006E7468 }
function QueryMachineResultGetTargetCustomName(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F48 else Result := '';
end;

{ $006E749C }
procedure QueryMachineResultSetTargetCustomName(resulthandle:Integer;const targetcustomname:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F48:=targetcustomname;
end;

{ $006E74C4 }
function QueryMachineResultGetTargetQueryID(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F4C else Result := '';
end;

{ $006E74F8 }
procedure QueryMachineResultSetTargetQueryID(resulthandle:Integer;const targetqueryid:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F4C:=targetqueryid;
end;

{ $006E7520 }
function QueryMachineResultGetTargetMarkerID(resulthandle:Integer):Integer;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F50 else Result := 0;
end;

{ $006E7540 }
procedure QueryMachineResultSetTargetMarkerID(resulthandle:Integer;targetmarkerid:Integer);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F50:=targetmarkerid;
end;

{ $006E7560 }
function QueryMachineResultGetTargetDoCollide(resulthandle:Integer):Boolean;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F54 else Result := False;
end;

{ $006E7580 }
procedure QueryMachineResultSetTargetDoCollide(resulthandle:Integer;targetdocollide:Boolean);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F54:=targetdocollide;
end;

{ $006E75A0 }
function QueryMachineResultGetTargetDoUncollide(resulthandle:Integer):Boolean;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F55 else Result := False;
end;

{ $006E75C0 }
procedure QueryMachineResultSetTargetDoUncollide(resulthandle:Integer;targetdouncollide:Boolean);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F55:=targetdouncollide;
end;

{ $006E75E0 }
function QueryMachineResultGetTargetOnCollide(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F58 else Result := '';
end;

{ $006E7614 }
procedure QueryMachineResultSetTargetOnCollide(resulthandle:Integer;const targetoncollide:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F58:=targetoncollide;
end;

{ $006E763C }
function QueryMachineResultGetTargetOnUncollide(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F5C else Result := '';
end;

{ $006E7670 }
procedure QueryMachineResultSetTargetOnUncollide(resulthandle:Integer;const targetonuncollide:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F5C:=targetonuncollide;
end;

{ $006E7698 }
function QueryMachineResultGetDisableQueryID(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F60 else Result := '';
end;

{ $006E76CC }
procedure QueryMachineResultSetDisableQueryID(resulthandle:Integer;const val:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F60:=val;
end;

{ $006E76F4 }
function QueryMachineResultGetDisableResultID(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F64 else Result := '';
end;

{ $006E7728 }
procedure QueryMachineResultSetDisableResultID(resulthandle:Integer;const val:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F64:=val;
end;

{ $006E7750 }
function QueryMachineResultGetNextResultID(resulthandle:Integer):AnsiString;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F68 else Result := '';
end;

{ $006E7784 }
procedure QueryMachineResultSetNextResultID(resulthandle:Integer;const val:AnsiString);stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Obj.F68:=val;
end;

{ $006E77AC }
function QueryMachineResultGetCustomParserHandle(resulthandle:Integer):Integer;stdcall;
var
  Obj: TXResult;
begin
 Obj := Sub_00705944.Sub_00705F70(resulthandle);
 if Obj<>nil then Result := Obj.F6C else Result := 0;
end;

{ $006E77CC }
procedure QueryMachineQuestSaveToParserFile(const filename:AnsiString);stdcall;
begin

 TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E3A6C(filename);
end;

{ $006E77E8 }
procedure QueryMachineQuestLoadFromParserFile(const filename:AnsiString);stdcall;
begin

 TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E3D34(filename);
end;

{ $006E7804 }
function QueryMachineQuestQueryLast():Integer;stdcall;
begin

 Result := TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E3978;
end;

{ $006E7814 }
function QueryMachineQuestQueryGet(const id:AnsiString):Integer;stdcall;
begin

 Result := Sub_005E3998(Sub_00705944.Sub_00705E48, id);
end;

{ $006E7830 }
procedure QueryMachineQuestQueryDelete(const id:AnsiString);stdcall;
begin

 TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E39A4(id);
end;

{ $006E784C }
procedure QueryMachineQuestQueryDeleteLast();stdcall;
begin

 TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E39C4;
end;

{ $006E785C }
function QueryMachineQuestQueryCreate(const id:AnsiString):Integer;stdcall;
begin

 Result := TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E39EC(id);
end;

{ $006E7878 }
function QueryMachineQuestQueryAddNew(const id:AnsiString):Integer;stdcall;
begin

 Result := TXQueryMachine(Sub_00705944.Sub_00705E48).Sub_005E3A24(id);
end;

{ $006E7894 }
procedure QueryMachineQuestQueriesClear();stdcall;
begin

 Sub_005E3A54(Sub_00705944.Sub_00705E48);
end;

{ $006E78A4 }
function QueryMachineQuestQueriesCount():Integer;stdcall;
begin

 Result := Sub_005E3A60(Sub_00705944.Sub_00705E48);
end;

{ $006E78B4 }
function QueryMachineGetQuestOnInitial():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$68 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E78D0 }
procedure QueryMachineSetQuestOnInitial(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$68 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E78EC }
function QueryMachineGetQuestOnAfterLoad():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$6C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7908 }
procedure QueryMachineSetQuestOnAfterLoad(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$6C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7924 }
function QueryMachineGetQuestOnBeforeSave():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$70 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7940 }
procedure QueryMachineSetQuestOnBeforeSave(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$70 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E795C }
function QueryMachineGetQuestQueriesHandle():Integer;stdcall;
begin
  // PORT: not ported yet: field +$64 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E796C }
function QueryMachineGetQuestOnProgress():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$74 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7988 }
procedure QueryMachineSetQuestOnProgress(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$74 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E79A4 }
function QueryMachineGetQuestProgressInterval():Integer;stdcall;
begin
  // PORT: not ported yet: field +$78 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E79B4 }
procedure QueryMachineSetQuestProgressInterval(val:Integer);stdcall;
begin
  // PORT: not ported yet: field +$78 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E79CC }
function QueryMachineGetQuestOnAfterBattle():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$88 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E79EC }
procedure QueryMachineSetQuestOnAfterBattle(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$88 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7A0C }
function QueryMachineGetQuestOnBeforeBattle():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$8C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7A2C }
procedure QueryMachineSetQuestOnBeforeBattle(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$8C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7A4C }
function QueryMachineGetQuestOnChangeArmy():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$90 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7A6C }
procedure QueryMachineSetQuestOnChangeArmy(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$90 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7A8C }
function QueryMachineGetQuestOnChangeInventory():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$90 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7AAC }
procedure QueryMachineSetQuestOnChangeInventory(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$90 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7ACC }
function QueryMachineGetQuestOnCollideObject():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$98 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7AEC }
procedure QueryMachineSetQuestOnCollideObject(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$98 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7B0C }
function QueryMachineGetQuestOnUncollideObject():AnsiString;stdcall;
begin
  // PORT: not ported yet: field +$9C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7B2C }
procedure QueryMachineSetQuestOnUncollideObject(const val:AnsiString);stdcall;
begin
  // PORT: not ported yet: field +$9C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7B4C }
procedure QueryMachineExecuteQuestOnAfterBattle();stdcall;
begin
  // PORT: not ported yet: field +$88 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7B88 }
procedure QueryMachineExecuteQuestOnBeforeBattle();stdcall;
begin
  // PORT: not ported yet: field +$8C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7BC4 }
procedure QueryMachineExecuteQuestOnChangeArmy();stdcall;
begin
  // PORT: not ported yet: field +$90 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7C00 }
procedure QueryMachineExecuteQuestOnChangeInventory();stdcall;
begin
  // PORT: not ported yet: field +$94 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7C3C }
procedure QueryMachineExecuteQuestOnCollideObject();stdcall;
begin
  // PORT: not ported yet: field +$98 on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E7C78 }
procedure QueryMachineExecuteQuestOnUncollideObject();stdcall;
begin
  // PORT: not ported yet: field +$9C on untyped (Sub_00705944.Sub_00705E48)
end;

{ $006E0900 }
procedure RegisterQueryMachine(Script: TDSUnit);
begin
  Script.AddFunction('procedure QueryMachineSaveRuntimeToParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)', @QueryMachineSaveRuntimeToParserFile);
  Script.AddFunction('procedure QueryMachineLoadRuntimeFromParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)', @Sub_006E5DE8);
  Script.AddFunction('procedure QueryMachineDestroy', @QueryMachineDestroy);
  Script.AddFunction('procedure QueryMachineSaveToParserFile(const filename : String)', @QueryMachineSaveToParserFile);
  Script.AddFunction('procedure QueryMachineLoadFromParserFile(const filename : String)', @QueryMachineLoadFromParserFile);
  Script.AddFunction('procedure QueryMachineCustomSaveToParserFile(const filename : String)', @QueryMachineCustomSaveToParserFile);
  Script.AddFunction('procedure QueryMachineCustomLoadFromParserFile(const filename : String)', @QueryMachineCustomLoadFromParserFile);
  Script.AddFunction(' function QueryMachineCustomQueryLast : Integer', @QueryMachineCustomQueryLast);
  Script.AddFunction(' function QueryMachineCustomQueryGet(const id : String) : Integer', @QueryMachineCustomQueryGet);
  Script.AddFunction('procedure QueryMachineCustomQueryDelete(const id : String)', @QueryMachineCustomQueryDelete);
  Script.AddFunction('procedure QueryMachineCustomQueryDeleteLast', @QueryMachineCustomQueryDeleteLast);
  Script.AddFunction(' function QueryMachineCustomQueryCreate(const id : String) : Integer', @QueryMachineCustomQueryCreate);
  Script.AddFunction('procedure QueryMachineCustomQueriesClear', @QueryMachineCustomQueriesClear);
  Script.AddFunction(' function QueryMachineCustomQueriesCount : Integer', @QueryMachineCustomQueriesCount);
  Script.AddFunction(' function QueryMachineGetStateMachineHandle : Integer', @QueryMachineGetStateMachineHandle);
  Script.AddFunction('procedure QueryMachineExecuteState(const state : String; const exechandle : Integer; const execevent : String)', @Sub_006E5F34);
  Script.AddFunction(' function QueryMachineIsResultHandle(const handle : Integer) : Boolean', @QueryMachineIsResultHandle);
  Script.AddFunction(' function QueryMachineIsQueryHandle(const handle : Integer) : Boolean', @QueryMachineIsQueryHandle);
  Script.AddFunction(' function QueryMachineIsExecutedEvent : Boolean', @QueryMachineIsExecutedEvent);
  Script.AddFunction(' function QueryMachineGetExecutedHandle : Integer', @QueryMachineGetExecutedHandle);
  Script.AddFunction(' function QueryMachineGetExecutedEvent : String', @Sub_006E6020);
  Script.AddFunction(' function QueryMachineGetOnInitial : String', @QueryMachineGetOnInitial);
  Script.AddFunction('procedure QueryMachineSetOnInitial(const val : String)', @QueryMachineSetOnInitial);
  Script.AddFunction(' function QueryMachineGetOnAfterLoad : String', @QueryMachineGetOnAfterLoad);
  Script.AddFunction('procedure QueryMachineSetOnAfterLoad(const val : String)', @QueryMachineSetOnAfterLoad);
  Script.AddFunction(' function QueryMachineGetOnBeforeSave : String', @QueryMachineGetOnBeforeSave);
  Script.AddFunction('procedure QueryMachineSetOnBeforeSave(const val : String)', @QueryMachineSetOnBeforeSave);
  Script.AddFunction(' function QueryMachineGetCustomOnInitial : String', @QueryMachineGetCustomOnInitial);
  Script.AddFunction('procedure QueryMachineSetCustomOnInitial(const val : String)', @QueryMachineSetCustomOnInitial);
  Script.AddFunction(' function QueryMachineGetCustomOnAfterLoad : String', @QueryMachineGetCustomOnAfterLoad);
  Script.AddFunction('procedure QueryMachineSetCustomOnAfterLoad(const val : String)', @QueryMachineSetCustomOnAfterLoad);
  Script.AddFunction(' function QueryMachineGetCustomOnBeforeSave : String', @QueryMachineGetCustomOnBeforeSave);
  Script.AddFunction('procedure QueryMachineSetCustomOnBeforeSave(const val : String)', @QueryMachineSetCustomOnBeforeSave);
  Script.AddFunction(' function QueryMachineGetQueriesHandle : Integer', @QueryMachineGetQueriesHandle);
  Script.AddFunction(' function QueryMachineGetCustomQueriesHandle : Integer', @QueryMachineGetCustomQueriesHandle);
  Script.AddFunction(' function QueryMachineQueriesAdd(const querieshandle : Integer) : Integer', @Sub_006E61BC);
  Script.AddFunction('procedure QueryMachineQueriesDelete(const querieshandle, index : Integer)', @QueryMachineQueriesDelete);
  Script.AddFunction(' function QueryMachineQueriesInsert(const querieshandle, index : Integer) : Integer', @Sub_006E6204);
  Script.AddFunction(' function QueryMachineQueriesRemove(const querieshandle, queryhandle : Integer) : Integer', @QueryMachineQueriesRemove);
  Script.AddFunction(' function QueryMachineQueriesCount(const querieshandle : Integer) : Integer', @QueryMachineQueriesCount);
  Script.AddFunction('procedure QueryMachineQueriesClear(const querieshandle : Integer)', @QueryMachineQueriesClear);
  Script.AddFunction(' function QueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle : Integer) : Integer', @QueryMachineQueriesIndexOfByHandle);
  Script.AddFunction(' function QueryMachineQueriesIndexOfByID(const querieshandle : Integer; const cid : String) : Integer', @QueryMachineQueriesIndexOfByID);
  Script.AddFunction(' function QueryMachineQueriesGetByIndex(const querieshandle, index : Integer) : Integer', @Sub_006E6314);
  Script.AddFunction(' function QueryMachineQueriesGetByID(const querieshandle : Integer; const cid : String) : Integer', @Sub_006E6340);
  Script.AddFunction(' function QueryMachineQueriesGetOrAddByID(const querieshandle : Integer; const cid : String) : Integer', @Sub_006E636C);
  Script.AddFunction(' function QueryMachineQueryGetQueries(const queryhandle : Integer) : Integer', @QueryMachineQueryGetQueries);
  Script.AddFunction('procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer)', @QueryMachineQueryAssign);
  Script.AddFunction('procedure QueryMachineQueryExecuteState(const queryhandle : Integer; const state : String; const execevent : String)', @Sub_006E63F0);
  Script.AddFunction('procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer)', @QueryMachineQueryDoCreateExecute);
  Script.AddFunction('procedure QueryMachineQueryDoParserExecute(const queryhandle : Integer)', @QueryMachineQueryDoParserExecute);
  Script.AddFunction('procedure QueryMachineQueryDoCloseExecute(const queryhandle : Integer)', @QueryMachineQueryDoCloseExecute);
  Script.AddFunction('procedure QueryMachineQueryDoProgressExecute(const queryhandle : Integer)', @QueryMachineQueryDoProgressExecute);
  Script.AddFunction(' function QueryMachineQueryGetResults(const queryhandle : Integer) : Integer', @QueryMachineQueryGetResults);
  Script.AddFunction(' function QueryMachineQueryGetID(const queryhandle : Integer) : String', @QueryMachineQueryGetID);
  Script.AddFunction('procedure QueryMachineQuerySetID(const queryhandle : Integer; const cid : String)', @QueryMachineQuerySetID);
  Script.AddFunction(' function QueryMachineQueryGetTable(const queryhandle : Integer) : String', @QueryMachineQueryGetTable);
  Script.AddFunction('procedure QueryMachineQuerySetTable(const queryhandle : Integer; const table : String)', @QueryMachineQuerySetTable);
  Script.AddFunction(' function QueryMachineQueryGetKey(const queryhandle : Integer) : String', @QueryMachineQueryGetKey);
  Script.AddFunction(' function QueryMachineQueryGetKeyValue(const queryhandle : Integer) : String', @QueryMachineQueryGetKeyValue);
  Script.AddFunction('procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String)', @QueryMachineQuerySetKey);
  Script.AddFunction(' function QueryMachineQueryGetClear(const queryhandle : Integer) : Boolean)', @Sub_006E6614);
  Script.AddFunction('procedure QueryMachineQuerySetClear(const queryhandle : Integer; const clear : Boolean)', @QueryMachineQuerySetClear);
  Script.AddFunction(' function QueryMachineQueryGetHistory(const queryhandle : Integer) : Boolean)', @Sub_006E6654);
  Script.AddFunction('procedure QueryMachineQuerySetHistory(const queryhandle : Integer; const history : Boolean)', @QueryMachineQuerySetHistory);
  Script.AddFunction(' function QueryMachineQueryGetIcon(const queryhandle : Integer) : String', @QueryMachineQueryGetIcon);
  Script.AddFunction('procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String)', @QueryMachineQuerySetIcon);
  Script.AddFunction(' function QueryMachineQueryGetStyle(const queryhandle : Integer) : String', @QueryMachineQueryGetStyle);
  Script.AddFunction('procedure QueryMachineQuerySetStyle(const queryhandle : Integer; const style : String)', @QueryMachineQuerySetStyle);
  Script.AddFunction(' function QueryMachineQueryGetCaption(const queryhandle : Integer) : String', @QueryMachineQueryGetCaption);
  Script.AddFunction(' function QueryMachineQueryGetCaptionValue(const queryhandle : Integer) : String', @QueryMachineQueryGetCaptionValue);
  Script.AddFunction('procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption : String)', @QueryMachineQuerySetCaption);
  Script.AddFunction(' function QueryMachineQueryGetBackgroundImage(const queryhandle : Integer) : String', @QueryMachineQueryGetBackgroundImage);
  Script.AddFunction('procedure QueryMachineQuerySetBackgroundImage(const queryhandle : Integer; const backgroundimage : String)', @QueryMachineQuerySetBackgroundImage);
  Script.AddFunction(' function QueryMachineQueryGetPriority(const queryhandle : Integer) : Integer', @QueryMachineQueryGetPriority);
  Script.AddFunction('procedure QueryMachineQuerySetPriority(const queryhandle : Integer; const priority : Integer)', @QueryMachineQuerySetPriority);
  Script.AddFunction(' function QueryMachineQueryGetOnCreate(const queryhandle : Integer) : String', @QueryMachineQueryGetOnCreate);
  Script.AddFunction('procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate : String)', @QueryMachineQuerySetOnCreate);
  Script.AddFunction(' function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String', @QueryMachineQueryGetOnParser);
  Script.AddFunction('procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser : String)', @QueryMachineQuerySetOnParser);
  Script.AddFunction(' function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String', @QueryMachineQueryGetOnClose);
  Script.AddFunction('procedure QueryMachineQuerySetOnClose(const queryhandle : Integer; const onclose : String)', @QueryMachineQuerySetOnClose);
  Script.AddFunction(' function QueryMachineQueryGetOnProgress(const queryhandle : Integer) : String', @QueryMachineQueryGetOnProgress);
  Script.AddFunction('procedure QueryMachineQuerySetOnProgress(const queryhandle : Integer; const onprogress : String)', @QueryMachineQuerySetOnProgress);
  Script.AddFunction(' function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean', @QueryMachineQueryGetEnable);
  Script.AddFunction('procedure QueryMachineQuerySetEnable(const queryhandle : Integer; const enable : Boolean)', @QueryMachineQuerySetEnable);
  Script.AddFunction(' function QueryMachineQueryGetVisible(const queryhandle : Integer) : Boolean', @QueryMachineQueryGetVisible);
  Script.AddFunction('procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible : Boolean)', @QueryMachineQuerySetVisible);
  Script.AddFunction(' function QueryMachineQueryGetUnique(const queryhandle : Integer) : Boolean', @QueryMachineQueryGetUnique);
  Script.AddFunction('procedure QueryMachineQuerySetUnique(const queryhandle : Integer; const unique : Boolean)', @QueryMachineQuerySetUnique);
  Script.AddFunction(' function QueryMachineQueryGetUniqueEnable(const queryhandle : Integer) : Boolean', @QueryMachineQueryGetUniqueEnable);
  Script.AddFunction('procedure QueryMachineQuerySetUniqueEnable(const queryhandle : Integer; const uniqueenable : Boolean)', @QueryMachineQuerySetUniqueEnable);
  Script.AddFunction(' function QueryMachineQueryGetCustomParserHandle(const queryhandle : Integer) : Integer', @QueryMachineQueryGetCustomParserHandle);
  Script.AddFunction(' function QueryMachineResultsGetQuery(const resultshandle : Integer) : Integer', @QueryMachineResultsGetQuery);
  Script.AddFunction('procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle : Integer)', @QueryMachineResultsAssign);
  Script.AddFunction(' function QueryMachineResultsAdd(const resultshandle : Integer) : Integer', @Sub_006E6B60);
  Script.AddFunction('procedure QueryMachineResultsDelete(const resultshandle, index : Integer)', @QueryMachineResultsDelete);
  Script.AddFunction(' function QueryMachineResultsInsert(const resultshandle, index : Integer) : Integer', @Sub_006E6BA8);
  Script.AddFunction(' function QueryMachineResultsRemove(const resultshandle, resulthandle : Integer) : Integer', @QueryMachineResultsRemove);
  Script.AddFunction(' function QueryMachineResultsCount(const resultshandle : Integer) : Integer', @QueryMachineResultsCount);
  Script.AddFunction('procedure QueryMachineResultsClear(const resultshandle : Integer)', @QueryMachineResultsClear);
  Script.AddFunction(' function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle : Integer) : Integer', @QueryMachineResultsIndexOfByHandle);
  Script.AddFunction(' function QueryMachineResultsIndexOfByID(const resultshandle : Integer; const cid : String) : Integer', @QueryMachineResultsIndexOfByID);
  Script.AddFunction(' function QueryMachineResultsGetByIndex(const resultshandle, index : Integer) : Integer', @Sub_006E6CB8);
  Script.AddFunction(' function QueryMachineResultsGetByID(const resultshandle : Integer; const cid : String) : Integer', @Sub_006E6CE4);
  Script.AddFunction(' function QueryMachineResultsGetOrAddByID(const resultshandle : Integer; const cid : String) : Integer', @Sub_006E6D10);
  Script.AddFunction(' function QueryMachineResultGetResults(const resulthandle : Integer) : Integer', @QueryMachineResultGetResults);
  Script.AddFunction(' function QueryMachineResultGetQuery(const resulthandle : Integer) : Integer', @Sub_006E6D5C);
  Script.AddFunction('procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer)', @QueryMachineResultAssign);
  Script.AddFunction('procedure QueryMachineResultExecuteState(const resulthandle : Integer; const state : String; const execevent : String)', @Sub_006E6DBC);
  Script.AddFunction('procedure QueryMachineResultDoParserExecute(const resulthandle : Integer)', @QueryMachineResultDoParserExecute);
  Script.AddFunction('procedure QueryMachineResultDoCreateExecute(const resulthandle : Integer)', @QueryMachineResultDoCreateExecute);
  Script.AddFunction('procedure QueryMachineResultDoSelectExecute(const resulthandle : Integer)', @QueryMachineResultDoSelectExecute);
  Script.AddFunction('procedure QueryMachineResultDoTargetCollideExecute(const resulthandle : Integer)', @QueryMachineResultDoTargetCollideExecute);
  Script.AddFunction('procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer)', @QueryMachineResultDoTargetUncollideExecute);
  Script.AddFunction(' function QueryMachineResultGetID(const resulthandle : Integer) : String', @QueryMachineResultGetID);
  Script.AddFunction('procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String)', @QueryMachineResultSetID);
  Script.AddFunction(' function QueryMachineResultGetTable(const resulthandle : Integer) : String', @QueryMachineResultGetTable);
  Script.AddFunction('procedure QueryMachineResultSetTable(const resulthandle : Integer; const table : String)', @QueryMachineResultSetTable);
  Script.AddFunction(' function QueryMachineResultGetKey(const resulthandle : Integer) : String', @QueryMachineResultGetKey);
  Script.AddFunction(' function QueryMachineResultGetKeyValue(const resulthandle : Integer) : String', @QueryMachineResultGetKeyValue);
  Script.AddFunction('procedure QueryMachineResultSetKey(const resulthandle : Integer; const key : String)', @QueryMachineResultSetKey);
  Script.AddFunction(' function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean', @QueryMachineResultGetEnable);
  Script.AddFunction('procedure QueryMachineResultSetEnable(const resulthandle : Integer; const enable : Boolean)', @QueryMachineResultSetEnable);
  Script.AddFunction(' function QueryMachineResultGetVisible(const resulthandle : Integer) : Boolean', @QueryMachineResultGetVisible);
  Script.AddFunction('procedure QueryMachineResultSetVisible(const resulthandle : Integer; const visible : Boolean)', @QueryMachineResultSetVisible);
  Script.AddFunction(' function QueryMachineResultGetNextQuery(const resulthandle : Integer) : String', @QueryMachineResultGetNextQuery);
  Script.AddFunction('procedure QueryMachineResultSetNextQuery(const resulthandle : Integer; const nextQuery : String)', @QueryMachineResultSetNextQuery);
  Script.AddFunction(' function QueryMachineResultGetIcon(const resulthandle : Integer) : String', @QueryMachineResultGetIcon);
  Script.AddFunction('procedure QueryMachineResultSetIcon(const resulthandle : Integer; const icon : String)', @QueryMachineResultSetIcon);
  Script.AddFunction(' function QueryMachineResultGetStyle(const resulthandle : Integer) : String', @QueryMachineResultGetStyle);
  Script.AddFunction('procedure QueryMachineResultSetStyle(const resulthandle : Integer; const style : String)', @QueryMachineResultSetStyle);
  Script.AddFunction(' function QueryMachineResultGetOnParser(const resulthandle : Integer) : String', @QueryMachineResultGetOnParser);
  Script.AddFunction('procedure QueryMachineResultSetOnParser(const resulthandle : Integer; const onparser : String)', @QueryMachineResultSetOnParser);
  Script.AddFunction(' function QueryMachineResultGetOnCreate(const resulthandle : Integer) : String', @QueryMachineResultGetOnCreate);
  Script.AddFunction('procedure QueryMachineResultSetOnCreate(const resulthandle : Integer; const oncreate : String)', @QueryMachineResultSetOnCreate);
  Script.AddFunction(' function QueryMachineResultGetOnSelect(const resulthandle : Integer) : String', @QueryMachineResultGetOnSelect);
  Script.AddFunction('procedure QueryMachineResultSetOnSelect(const resulthandle : Integer; const onselect : String)', @QueryMachineResultSetOnSelect);
  Script.AddFunction(' function QueryMachineResultGetTagInteger(const resulthandle : Integer) : Integer', @QueryMachineResultGetTagInteger);
  Script.AddFunction('procedure QueryMachineResultSetTagInteger(const resulthandle : Integer; const taginteger : Integer)', @QueryMachineResultSetTagInteger);
  Script.AddFunction(' function QueryMachineResultGetTagString(const resulthandle : Integer) : String', @QueryMachineResultGetTagString);
  Script.AddFunction('procedure QueryMachineResultSetTagString(const resulthandle : Integer; const tagstring : String)', @QueryMachineResultSetTagString);
  Script.AddFunction(' function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float', @QueryMachineResultGetTagFloat);
  Script.AddFunction('procedure QueryMachineResultSetTagFloat(const resulthandle : Integer; const tagfloat : Float)', @QueryMachineResultSetTagFloat);
  Script.AddFunction(' function QueryMachineResultGetTargetObject(const resulthandle : Integer) : String', @QueryMachineResultGetTargetObject);
  Script.AddFunction('procedure QueryMachineResultSetTargetObject(const resulthandle : Integer; const targetobject : String)', @QueryMachineResultSetTargetObject);
  Script.AddFunction(' function QueryMachineResultGetTargetUniqID(const resulthandle : Integer) : Integer', @QueryMachineResultGetTargetUniqID);
  Script.AddFunction('procedure QueryMachineResultSetTargetUniqID(const resulthandle : Integer; const targetuniqid : Integer)', @QueryMachineResultSetTargetUniqID);
  Script.AddFunction(' function QueryMachineResultGetTargetPlayerName(const resulthandle : Integer) : String', @QueryMachineResultGetTargetPlayerName);
  Script.AddFunction('procedure QueryMachineResultSetTargetPlayerName(const resulthandle : Integer; const targetplayername : String)', @QueryMachineResultSetTargetPlayerName);
  Script.AddFunction(' function QueryMachineResultGetTargetCustomName(const resulthandle : Integer) : String', @QueryMachineResultGetTargetCustomName);
  Script.AddFunction('procedure QueryMachineResultSetTargetCustomName(const resulthandle : Integer; const targetcustomname : String)', @QueryMachineResultSetTargetCustomName);
  Script.AddFunction(' function QueryMachineResultGetTargetQueryID(const resulthandle : Integer) : String', @QueryMachineResultGetTargetQueryID);
  Script.AddFunction('procedure QueryMachineResultSetTargetQueryID(const resulthandle : Integer; const targetqueryid : String)', @QueryMachineResultSetTargetQueryID);
  Script.AddFunction(' function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer', @QueryMachineResultGetTargetMarkerID);
  Script.AddFunction('procedure QueryMachineResultSetTargetMarkerID(const resulthandle : Integer; const targetmarkerid : Integer)', @QueryMachineResultSetTargetMarkerID);
  Script.AddFunction(' function QueryMachineResultGetTargetDoCollide(const resulthandle : Integer) : Boolean', @QueryMachineResultGetTargetDoCollide);
  Script.AddFunction('procedure QueryMachineResultSetTargetDoCollide(const resulthandle : Integer; const targetdocollide : Boolean)', @QueryMachineResultSetTargetDoCollide);
  Script.AddFunction(' function QueryMachineResultGetTargetDoUncollide(const resulthandle : Integer) : Boolean', @QueryMachineResultGetTargetDoUncollide);
  Script.AddFunction('procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const targetdouncollide : Boolean)', @QueryMachineResultSetTargetDoUncollide);
  Script.AddFunction(' function QueryMachineResultGetTargetOnCollide(const resulthandle : Integer) : String', @QueryMachineResultGetTargetOnCollide);
  Script.AddFunction('procedure QueryMachineResultSetTargetOnCollide(const resulthandle : Integer; const targetoncollide : String)', @QueryMachineResultSetTargetOnCollide);
  Script.AddFunction(' function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) : String', @QueryMachineResultGetTargetOnUncollide);
  Script.AddFunction('procedure QueryMachineResultSetTargetOnUncollide(const resulthandle : Integer; const targetonuncollide : String)', @QueryMachineResultSetTargetOnUncollide);
  Script.AddFunction(' function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String', @QueryMachineResultGetDisableQueryID);
  Script.AddFunction('procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val : String)', @QueryMachineResultSetDisableQueryID);
  Script.AddFunction(' function QueryMachineResultGetDisableResultID(const resulthandle : Integer) : String', @QueryMachineResultGetDisableResultID);
  Script.AddFunction('procedure QueryMachineResultSetDisableResultID(const resulthandle : Integer; const val : String)', @QueryMachineResultSetDisableResultID);
  Script.AddFunction(' function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String', @QueryMachineResultGetNextResultID);
  Script.AddFunction('procedure QueryMachineResultSetNextResultID(const resulthandle : Integer; const val : String)', @QueryMachineResultSetNextResultID);
  Script.AddFunction(' function QueryMachineResultGetCustomParserHandle(const resulthandle : Integer) : Integer', @QueryMachineResultGetCustomParserHandle);
  Script.AddFunction('procedure QueryMachineQuestSaveToParserFile(const filename : String)', @QueryMachineQuestSaveToParserFile);
  Script.AddFunction('procedure QueryMachineQuestLoadFromParserFile(const filename : String)', @QueryMachineQuestLoadFromParserFile);
  Script.AddFunction(' function QueryMachineQuestQueryLast : Integer', @QueryMachineQuestQueryLast);
  Script.AddFunction(' function QueryMachineQuestQueryGet(const id : String) : Integer', @QueryMachineQuestQueryGet);
  Script.AddFunction('procedure QueryMachineQuestQueryDelete(const id : String)', @QueryMachineQuestQueryDelete);
  Script.AddFunction('procedure QueryMachineQuestQueryDeleteLast', @QueryMachineQuestQueryDeleteLast);
  Script.AddFunction(' function QueryMachineQuestQueryCreate(const id : String) : Integer', @QueryMachineQuestQueryCreate);
  Script.AddFunction(' function QueryMachineQuestQueryAddNew(const id : String) : Integer', @QueryMachineQuestQueryAddNew);
  Script.AddFunction('procedure QueryMachineQuestQueriesClear', @QueryMachineQuestQueriesClear);
  Script.AddFunction(' function QueryMachineQuestQueriesCount : Integer', @QueryMachineQuestQueriesCount);
  Script.AddFunction(' function QueryMachineGetQuestOnInitial : String', @QueryMachineGetQuestOnInitial);
  Script.AddFunction('procedure QueryMachineSetQuestOnInitial(const val : String)', @QueryMachineSetQuestOnInitial);
  Script.AddFunction(' function QueryMachineGetQuestOnAfterLoad : String', @QueryMachineGetQuestOnAfterLoad);
  Script.AddFunction('procedure QueryMachineSetQuestOnAfterLoad(const val : String)', @QueryMachineSetQuestOnAfterLoad);
  Script.AddFunction(' function QueryMachineGetQuestOnBeforeSave : String', @QueryMachineGetQuestOnBeforeSave);
  Script.AddFunction('procedure QueryMachineSetQuestOnBeforeSave(const val : String)', @QueryMachineSetQuestOnBeforeSave);
  Script.AddFunction(' function QueryMachineGetQuestQueriesHandle : Integer', @QueryMachineGetQuestQueriesHandle);
  Script.AddFunction(' function QueryMachineGetQuestOnProgress : String', @QueryMachineGetQuestOnProgress);
  Script.AddFunction('procedure QueryMachineSetQuestOnProgress(const val : String)', @QueryMachineSetQuestOnProgress);
  Script.AddFunction(' function QueryMachineGetQuestProgressInterval : Integer', @QueryMachineGetQuestProgressInterval);
  Script.AddFunction('procedure QueryMachineSetQuestProgressInterval(const val : Integer)', @QueryMachineSetQuestProgressInterval);
  Script.AddFunction(' function QueryMachineGetQuestOnAfterBattle : String', @QueryMachineGetQuestOnAfterBattle);
  Script.AddFunction('procedure QueryMachineSetQuestOnAfterBattle(const val : String)', @QueryMachineSetQuestOnAfterBattle);
  Script.AddFunction(' function QueryMachineGetQuestOnBeforeBattle : String', @QueryMachineGetQuestOnBeforeBattle);
  Script.AddFunction('procedure QueryMachineSetQuestOnBeforeBattle(const val : String)', @QueryMachineSetQuestOnBeforeBattle);
  Script.AddFunction(' function QueryMachineGetQuestOnChangeArmy : String', @QueryMachineGetQuestOnChangeArmy);
  Script.AddFunction('procedure QueryMachineSetQuestOnChangeArmy(const val : String)', @QueryMachineSetQuestOnChangeArmy);
  Script.AddFunction(' function QueryMachineGetQuestOnChangeInventory : String', @QueryMachineGetQuestOnChangeInventory);
  Script.AddFunction('procedure QueryMachineSetQuestOnChangeInventory(const val : String)', @QueryMachineSetQuestOnChangeInventory);
  Script.AddFunction(' function QueryMachineGetQuestOnCollideObject : String', @QueryMachineGetQuestOnCollideObject);
  Script.AddFunction('procedure QueryMachineSetQuestOnCollideObject(const val : String)', @QueryMachineSetQuestOnCollideObject);
  Script.AddFunction(' function QueryMachineGetQuestOnUncollideObject : String', @QueryMachineGetQuestOnUncollideObject);
  Script.AddFunction('procedure QueryMachineSetQuestOnUncollideObject(const val : String)', @QueryMachineSetQuestOnUncollideObject);
  Script.AddFunction('procedure QueryMachineExecuteQuestOnAfterBattle', @QueryMachineExecuteQuestOnAfterBattle);
  Script.AddFunction('procedure QueryMachineExecuteQuestOnBeforeBattle', @QueryMachineExecuteQuestOnBeforeBattle);
  Script.AddFunction('procedure QueryMachineExecuteQuestOnChangeArmy', @QueryMachineExecuteQuestOnChangeArmy);
  Script.AddFunction('procedure QueryMachineExecuteQuestOnChangeInventory', @QueryMachineExecuteQuestOnChangeInventory);
  Script.AddFunction('procedure QueryMachineExecuteQuestOnCollideObject', @QueryMachineExecuteQuestOnCollideObject);
end;

procedure Sub_006E0900(Script: TDSUnit);
begin
  RegisterQueryMachine(Script);
end;


end.
