unit PilotUnit09;
interface
type PItem=^TItem; TItem=packed record Pad:Integer; Key:Integer; end; PItems=^TItems; TItems=array[0..65535] of PItem; PList=^TList; TList=packed record Pad:array[0..7] of Byte; Data:PItems; Count:Integer; end; POuter=^TOuter; TOuter=packed record Pad:Integer; List:PList; end;

function sub_00546B54(Self:POuter; Key:Integer):Integer;
implementation

function sub_00546B54(Self:POuter; Key:Integer):Integer;
var I:Integer; begin Result:=-1; for I:=Self^.List^.Count-1 downto 0 do if Key=Self^.List^.Data^[I]^.Key then begin Result:=I; Break; end; end;
end.
