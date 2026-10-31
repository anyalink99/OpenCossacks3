unit C3TerrainOSWModels;
interface
uses SysUtils;
type TModelEvent=record Kind:Integer;A,B:Pointer;N:Integer;end;
var Enabled:Boolean=False;Calls,Count:Integer;Events:array[0..4095]of TModelEvent;
 PatternName,HitMask,ResourceName:AnsiString;
 CoordinateCount:Integer;CoordinateValues:array[0..31,0..3]of Single;
procedure Hit(Kind:Integer;A,B:Pointer;N:Integer);
procedure Touch;
procedure Reset;
implementation
procedure Hit(Kind:Integer;A,B:Pointer;N:Integer);
begin if not Enabled then raise Exception.Create('Terrain OSW fixture models disabled');Inc(Calls);if Count>High(Events)then raise Exception.Create('Owned model log full');Events[Count].Kind:=Kind;Events[Count].A:=A;Events[Count].B:=B;Events[Count].N:=N;Inc(Count);end;
procedure Touch;begin if not Enabled then raise Exception.Create('Terrain OSW fixture models disabled');Inc(Calls);end;
procedure Reset;begin Count:=0;CoordinateCount:=0;end;
end.
