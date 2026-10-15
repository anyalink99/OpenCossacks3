unit PilotUnit12;
interface
type PRoot=^TRoot; PManager=^TManager; PRecords=^TRecords; TRoot=packed record Pad:array[0..75] of Byte; Manager:PManager; end; TManager=packed record Pad:array[0..107] of Byte; Records:PRecords; end; TRecords=packed record Pad:array[0..123] of Byte; List:Pointer; end;
function dep_00705944:PRoot;
function dep_005B72C0(Self:PRecords):Boolean;
function dep_005B36B4(List:Pointer):Integer;
function sub_0068526C:Integer; stdcall;
implementation
function dep_00705944:PRoot; begin Result:=nil; end;
function dep_005B72C0(Self:PRecords):Boolean; begin Result:=False; end;
function dep_005B36B4(List:Pointer):Integer; begin Result:=0; end;
function sub_0068526C:Integer; stdcall;
begin if dep_005B72C0(dep_00705944^.Manager^.Records) then Result:=dep_005B36B4(dep_00705944^.Manager^.Records^.List) else Result:=0; end;
end.
