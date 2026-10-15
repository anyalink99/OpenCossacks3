unit PilotUnit14;
interface
type PItem=^TItem; TItem=packed record Pad:array[0..7] of Byte; Name:Pointer; end; PItems=^TItems; TItems=array[0..65535] of PItem; PList=^TList; TList=packed record Pad:array[0..7] of Byte; Data:PItems; end; POuter=^TOuter; TOuter=packed record Pad:array[0..343] of Byte; List:PList; end;
function dep_0056554C(Self:POuter):Integer;
function dep_0040BE30(A,B:Pointer):Boolean;
procedure dep_00565560(Self:POuter; Index:Integer);
procedure sub_005655A0(Self:POuter; Key:Pointer);
implementation
function dep_0056554C(Self:POuter):Integer; begin Result:=0; end;
function dep_0040BE30(A,B:Pointer):Boolean; begin Result:=False; end;
procedure dep_00565560(Self:POuter; Index:Integer); begin end;
procedure sub_005655A0(Self:POuter; Key:Pointer);
var I:Integer; begin for I:=0 to dep_0056554C(Self)-1 do if dep_0040BE30(Self^.List^.Data^[I]^.Name,Key) then begin dep_00565560(Self,I); Break; end; end;
end.
