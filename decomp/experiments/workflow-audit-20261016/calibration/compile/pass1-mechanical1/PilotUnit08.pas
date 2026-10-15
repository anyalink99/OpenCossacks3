unit PilotUnit08;
interface
type PItem=^TItem; TItem=packed record Pad:array[0..167] of Byte; Key:Integer; end; PItems=^TItems; TItems=array[0..65535] of PItem; PList=^TList; TList=packed record Pad:array[0..7] of Byte; Data:PItems; Count:Integer; end; POuter=^TOuter; TOuter=packed record Pad:array[0..51] of Byte; List:PList; end;

function sub_00768BD4(Self:POuter; Key:Integer):Integer;
implementation

function sub_00768BD4(Self:POuter; Key:Integer):Integer;
var I:Integer; begin Result := -1; for I := 0 to Self^.List^.Count-1 do if Key = Self^.List^.Data^[I]^.Key then begin Result:=I; Break; end; end;
end.
