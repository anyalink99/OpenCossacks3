unit PilotUnit11;
interface
type PRoot=^TRoot; PManager=^TManager; PRecords=^TRecords; TRoot=packed record Pad:array[0..75] of Byte; Manager:PManager; end; TManager=packed record Pad:array[0..107] of Byte; Records:PRecords; end; TRecords=packed record Pad:array[0..123] of Byte; List:Pointer; end;
function dep_00705944:PRoot;
procedure dep_005B5FF8(Self:PRecords; Email:Pointer);
procedure sub_006844BC(Email:Pointer); stdcall;
implementation
function dep_00705944:PRoot; begin Result:=nil; end;
procedure dep_005B5FF8(Self:PRecords; Email:Pointer); begin end;
procedure sub_006844BC(Email:Pointer); stdcall;
begin dep_005B5FF8(dep_00705944^.Manager^.Records,Email); end;
end.
