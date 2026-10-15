"""Hand-reasoned Pascal proposals from frozen native disassembly (no recognizer)."""
import json
from pathlib import Path
OUT=Path(__file__).parent
def unit(decl,impl,types='',helpers=''):
    helper_decls='\n'.join(line.split(' begin')[0] for line in helpers.splitlines())
    return 'unit PilotUnit;\ninterface\n'+types+'\n'+helper_decls+'\n'+decl+'\nimplementation\n'+helpers+'\n'+impl+'\nend.\n'
P=[]
def add(name,decl,body,types='',helpers='',deps=[]):
    P.append({'name':name,'source':unit(decl,decl+'\n'+body,types,helpers),'dependencies':[{'name':n,'va':int(n[4:],16)} for n in deps]})
add('sub_0046B978','procedure sub_0046B978;','begin end;')
add('sub_0078E450','procedure sub_0078E450(Self: POuter; Value: Byte);','begin Self^.Child^.Value := Value; end;',
 'type PChild=^TChild; TChild=packed record Pad:array[0..8] of Byte; Value:Byte; end; POuter=^TOuter; TOuter=packed record Pad:array[0..23] of Byte; Child:PChild; end;')
add('sub_005E9480','function sub_005E9480(Frame: Pointer): Boolean; cdecl;',
 'begin Result := (PByte(Integer(Frame)-9)^ and 4) <> 0; end;','type PByte=^Byte;')
add('sub_00704738','function sub_00704738(Self:POuter; Index:Integer):Integer;',
 'begin if (Index >= 0) and (Index < Self^.CountObject^.Count) then Result := Self^.Items^.Data^[Index] else Result := 0; end;',
 'type PInts=^TInts; TInts=array[0..65535] of Integer; PCount=^TCount; TCount=packed record Pad:array[0..7] of Byte; Count:Integer; end; PItems=^TItems; TItems=packed record Pad:array[0..35] of Byte; Data:PInts; end; POuter=^TOuter; TOuter=packed record Pad:array[0..635] of Byte; CountObject:PCount; Items:PItems; end;')
add('sub_0053C32C','procedure sub_0053C32C(Self:POuter; Index,Value:Integer);',
 'begin if (Index >= 0) and (Index < Self^.Count) then Self^.Items^[Index].Value := Value; end;',
 'type TItem=packed record Pad:array[0..27] of Byte; Value:Integer; Tail:Integer; end; PItems=^TItems; TItems=array[0..65535] of TItem; POuter=^TOuter; TOuter=packed record Pad:array[0..63] of Byte; Items:PItems; Count:Integer; end;')
add('sub_005EE31C','function sub_005EE31C(Self:POuter; Index:Integer):Integer;',
 'begin if (Self^.Items <> nil) and (Index < Self^.Count) then Result := Self^.Items^[Index+1] else Result := Self^.DefaultValue; end;',
 'type PInts=^TInts; TInts=array[0..65535] of Integer; POuter=^TOuter; TOuter=packed record Pad:array[0..563] of Byte; DefaultValue:Integer; Pad2:array[0..19] of Byte; Count:Integer; Items:PInts; end;')
add('sub_004CC3C0','procedure sub_004CC3C0(Self:POuter; Value:Byte);',
 'begin if Value <> Self^.Value then Self^.Value := Value; end;',
 'type POuter=^TOuter; TOuter=packed record Pad:array[0..117] of Byte; Value:Byte; end;')
add('sub_00768BD4','function sub_00768BD4(Self:POuter; Key:Integer):Integer;',
 'var I:Integer; begin Result := -1; for I := 0 to Self^.List^.Count-1 do if Key = Self^.List^.Data^[I]^.Key then begin Result:=I; Break; end; end;',
 'type PItem=^TItem; TItem=packed record Pad:array[0..167] of Byte; Key:Integer; end; PItems=^TItems; TItems=array[0..65535] of PItem; PList=^TList; TList=packed record Pad:array[0..7] of Byte; Data:PItems; Count:Integer; end; POuter=^TOuter; TOuter=packed record Pad:array[0..51] of Byte; List:PList; end;')
add('sub_00546B54','function sub_00546B54(Self:POuter; Key:Integer):Integer;',
 'var I:Integer; begin Result:=-1; for I:=Self^.List^.Count-1 downto 0 do if Key=Self^.List^.Data^[I]^.Key then begin Result:=I; Break; end; end;',
 'type PItem=^TItem; TItem=packed record Pad:Integer; Key:Integer; end; PItems=^TItems; TItems=array[0..65535] of PItem; PList=^TList; TList=packed record Pad:array[0..7] of Byte; Data:PItems; Count:Integer; end; POuter=^TOuter; TOuter=packed record Pad:Integer; List:PList; end;')
add('sub_008BB030','function sub_008BB030(Frame:Pointer):Integer; cdecl;',
 "var P:PChar; begin Result:=0; P:=PPChar(Integer(Frame)-4)^; if P^=#9 then begin Result:=1; PByte(Integer(Frame)-5)^:=1; Exit; end; while (P^=' ') and (Result<PConfig(PPointer(Integer(Frame)-12)^)^.Limit) do begin Inc(Result); Inc(P); PByte(Integer(Frame)-5)^:=1; end; if (P^=#9) and (Result<PConfig(PPointer(Integer(Frame)-12)^)^.Limit) then Inc(Result); end;",
 'type PPChar=^PChar; PByte=^Byte; PPointer=^Pointer; PConfig=^TConfig; TConfig=packed record Pad:array[0..771] of Byte; Limit:Integer; end;')
ROOT_TYPES='type PRoot=^TRoot; PManager=^TManager; PRecords=^TRecords; TRoot=packed record Pad:array[0..75] of Byte; Manager:PManager; end; TManager=packed record Pad:array[0..107] of Byte; Records:PRecords; end; TRecords=packed record Pad:array[0..123] of Byte; List:Pointer; end;'
add('sub_006844BC','procedure sub_006844BC(Email:Pointer); stdcall;',
 'begin dep_005B5FF8(dep_00705944^.Manager^.Records,Email); end;',ROOT_TYPES,
 'function dep_00705944:PRoot; begin Result:=nil; end;\nprocedure dep_005B5FF8(Self:PRecords; Email:Pointer); begin end;', ['dep_00705944','dep_005B5FF8'])
add('sub_0068526C','function sub_0068526C:Integer; stdcall;',
 'begin if dep_005B72C0(dep_00705944^.Manager^.Records) then Result:=dep_005B36B4(dep_00705944^.Manager^.Records^.List) else Result:=0; end;',ROOT_TYPES,
 'function dep_00705944:PRoot; begin Result:=nil; end;\nfunction dep_005B72C0(Self:PRecords):Boolean; begin Result:=False; end;\nfunction dep_005B36B4(List:Pointer):Integer; begin Result:=0; end;', ['dep_00705944','dep_005B72C0','dep_005B36B4'])
add('sub_005B4170','function sub_005B4170(Self:Pointer):Integer;',
 'var Value:Integer; begin dep_005B3FB0(Self,Value); Result:=Value; end;','',
 'procedure dep_005B3FB0(Self:Pointer; var Value:Integer); begin end;', ['dep_005B3FB0'])
add('sub_005655A0','procedure sub_005655A0(Self:POuter; Key:Pointer);',
 'var I:Integer; begin for I:=0 to dep_0056554C(Self)-1 do if dep_0040BE30(Self^.List^.Data^[I]^.Name,Key) then begin dep_00565560(Self,I); Break; end; end;',
 'type PItem=^TItem; TItem=packed record Pad:array[0..7] of Byte; Name:Pointer; end; PItems=^TItems; TItems=array[0..65535] of PItem; PList=^TList; TList=packed record Pad:array[0..7] of Byte; Data:PItems; end; POuter=^TOuter; TOuter=packed record Pad:array[0..343] of Byte; List:PList; end;',
 'function dep_0056554C(Self:POuter):Integer; begin Result:=0; end;\nfunction dep_0040BE30(A,B:Pointer):Boolean; begin Result:=False; end;\nprocedure dep_00565560(Self:POuter; Index:Integer); begin end;', ['dep_0056554C','dep_0040BE30','dep_00565560'])
(OUT/'submissions-pass1.json').write_text(json.dumps(P,indent=2),encoding='utf-8')
for p in P:
    d=OUT/'proposed-source';d.mkdir(exist_ok=True);(d/(p['name']+'-pass1.pas')).write_text(p['source'],encoding='utf-8')
print('hand-written proposals',len(P))
