unit C3SeasonState;
interface
uses Classes, SysUtils;
type
 TSeasonVector = array[0..3] of Single;
 PSeasonVector = ^TSeasonVector;
 TSeasonCache = class
  procedure Invalidate;
  procedure Clear;
 end;
 TSeasonOwner = class
  Gap004:array[0..23]of Byte;
  Cache:TSeasonCache;
  Objects:TSeasonCache;
 end;
 TSeasonLibrary = class;
 TSeasonSet = class
  Name:AnsiString;
  Seasons:array[0..3]of Pointer;
  Active:Byte;
  Pad019:array[0..2]of Byte;
  Owner:TSeasonOwner;
  Catalog:TSeasonLibrary;
  Vector24,Vector34:TSeasonVector;
  Gap044:array[0..64]of Byte;
  Flag85:Boolean;
  Pad086:Word;
  constructor Create;
  procedure Refresh;
  procedure Reset;
  procedure SetActive(Value:Byte);
  procedure BindOwner(Value:TSeasonOwner);
  function Selected:Pointer;
  procedure ReadFromStream(Stream:TStream);
  procedure WriteToStream(Stream:TStream);
 end;
 TSeasonLibrary = class(TList)
  Unknown10:TObject;
  Default:TSeasonSet;
  Unknown18:TObject;
  function Find(const Name:AnsiString):TSeasonSet;
 end;
type TSeasonBoundary=procedure(const Operation:AnsiString;Value:TObject);
var DefaultVectorA,DefaultVectorB:PSeasonVector;
 SeasonBoundary:TSeasonBoundary;
implementation
procedure NativeBoundary;begin raise Exception.Create('Retained native season boundary');end;
procedure TSeasonCache.Invalidate;begin if Assigned(SeasonBoundary)then SeasonBoundary('invalidate',Self)else NativeBoundary;end;
procedure TSeasonCache.Clear;begin if Assigned(SeasonBoundary)then SeasonBoundary('clear',Self)else NativeBoundary;end;
procedure TSeasonSet.Refresh;begin if Assigned(SeasonBoundary)then SeasonBoundary('refresh',Self)else NativeBoundary;end;
procedure TSeasonSet.Reset;begin if Assigned(SeasonBoundary)then SeasonBoundary('reset',Self)else NativeBoundary;end;
procedure TSeasonSet.BindOwner(Value:TSeasonOwner);begin Owner:=Value;end;
constructor TSeasonSet.Create;
begin
 inherited Create;
 Active:=0;
 Owner:=nil;
 Vector24:=DefaultVectorA^;
 Vector34:=DefaultVectorB^;
 Refresh;
 Flag85:=False;
end;
procedure TSeasonSet.SetActive(Value:Byte);
begin
 if Value<>Active then begin
  Owner.Cache.Invalidate;
  Owner.Objects.Clear;
  Active:=Value;
 end;
end;
function TSeasonSet.Selected:Pointer;
begin Result:=Seasons[Active];end;
procedure TSeasonSet.ReadFromStream(Stream:TStream);
var Value:ShortString;Flag:Byte;
begin
 if (Stream<>nil)and(Owner<>nil)then begin
  Reset;
  Stream.Read(Value,256);
  Name:=Value;
  Stream.Read(Flag,1);
  SetActive(Flag);
 end;
end;
procedure TSeasonSet.WriteToStream(Stream:TStream);
var Value:ShortString;
begin
 if Stream<>nil then begin
  Value:=Name;
  Stream.Write(Value,256);
  Stream.Write(Active,1);
 end;
end;
function TSeasonLibrary.Find(const Name:AnsiString):TSeasonSet;
var I:Integer;
begin
 Result:=Default;
 for I:=0 to Count-1 do
  if TSeasonSet(Items[I]).Name=Name then Result:=TSeasonSet(Items[I]);
end;
end.
