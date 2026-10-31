unit C3PakFiles;
interface
uses Classes,SysUtils,C3PakTypes,C3ObjectGraph;
type
 TPak=class;TPakCollection=class;TPakFileStream=class;
 TPakList=class
  Gap004:array[0..7]of Byte;Count:Integer;
  constructor Create;function Item(Index:Integer):TPak;procedure Add(Value:TPak);function RemoveLast:Integer;
  procedure V00;virtual;abstract;
  procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;
  procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;
  procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;
  procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;
  procedure V34;virtual;abstract;
  procedure V38;virtual;abstract;
  procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;
  procedure V44;virtual;abstract;
  procedure V48;virtual;abstract;
  procedure Clear;virtual;abstract;
 end;
 TPakMemory=class(TMemoryStream)constructor Create;end;
 TPakCollection=class
  Items:TPakList;
  constructor Create;procedure Clear;function Item(Index:Integer):TPak;function Count:Integer;
  function Ensure(const Name:AnsiString):TPak;function RemoveLast:Integer;
  function FindPak(const Name:AnsiString):TPak;function OpenFile(const Name:AnsiString;Cache:Boolean):TStream;
  function FindFile(const Name:AnsiString):TPak;procedure ListFiles(const Mask:AnsiString;Names:TStrings);
 end;
 TPakFileStream=class(TStream)
 private
  Pak:TPak;Entry:TPakEntry;Backing:TStream;Reserved:Integer;Cursor:Int64;
 protected
  function GetSize:Int64;override;
  procedure SetSize(const NewSize:Int64);override;
 public
  constructor Create(Owner:TPak;const Value:TPakEntry;Cache:Boolean);
  function Read(var Buffer;Count:Longint):Longint;override;
  function Write(const Buffer;Count:Longint):Longint;override;
  function Seek32(Offset:Longint;Origin:Word):Longint;
  function Seek64(const Offset:Int64;Origin:TSeekOrigin):Int64;
  function Seek(Offset:Longint;Origin:Word):Longint;overload;override;
  function Seek(const Offset:Int64;Origin:TSeekOrigin):Int64;overload;override;
 end;
 TPak=class
  Owner:TPakCollection;Header:TPakHeader;Stream:THandleStream;FileName,BasePath:AnsiString;PackedMagic:Boolean;Pad02D:array[0..2]of Byte;
  Active:TPakFileStream;Names:TStringList;Table:TPakEntries;LinearSearch:Boolean;Pad03D:array[0..2]of Byte;
  constructor Create(Collection:TPakCollection;const Name:AnsiString);
  procedure Load;procedure Clear;function Count:Integer;function Mode:Integer;
  function EntryName(Index:Integer):AnsiString;function Normalize(const Name:AnsiString):AnsiString;
  function Find(const Name:AnsiString):Integer;function Open(Index:Integer;Cache:Boolean):TStream;procedure ListFiles(const Mask:AnsiString;Output:TStrings);
 end;
 TPakClass=class of TPak;TPakFileClass=class of TPakFileStream;TListClass=class of TPakList;TMemoryClass=class of TPakMemory;TStringListClass=class of TStringList;THandleClass=class of THandleStream;
var FixtureMode:Boolean;FixtureCalls:Integer;
 NativePakClass:TPakClass;NativeFileClass:TPakFileClass;NativeListClass:TListClass;NativeMemoryClass:TMemoryClass;NativeStringsClass:TStringListClass;NativeHandleClass:THandleClass;
procedure XorBuffer(Buffer:Pointer;Position,Count:Int64);
function LowerPath(const Value:AnsiString):AnsiString;
function DirectoryPart(const Value:AnsiString):AnsiString;
function FilePart(const Value:AnsiString):AnsiString;
function ExtensionPart(const Value:AnsiString):AnsiString;
function FoldPath(const Value:AnsiString):AnsiString;
function ReplaceText(const Text,Old,New:AnsiString;Flags:TReplaceFlags):AnsiString;
function MaskBase(const Value:AnsiString):AnsiString;
function IsDiskPath(const Value:AnsiString):Boolean;
procedure SetCapacity(Names:TStringList;Value:Integer);
procedure ResizeWide(var Value:WideString;Count:Integer);
procedure FreeFixtureCache(Value:TPakFileStream);
function EntryArrayInfo:Pointer;
procedure CopyEntry(var Target:TPakEntry;const Source:TPakEntry);
const XorKey:array[0..15]of Byte=(152,131,132,142,130,159,131,146,158,131,130,154,143,132,159,137);
implementation
procedure Model;begin if not FixtureMode then raise Exception.Create('PAK fixtures disabled');Inc(FixtureCalls);end;
procedure Boundary;begin raise Exception.Create('Retained native PAK boundary');end;
function LowerPath(const Value:AnsiString):AnsiString;begin Model;Result:=SysUtils.AnsiLowerCase(Value);end;
function DirectoryPart(const Value:AnsiString):AnsiString;begin Model;Result:=SysUtils.ExtractFilePath(Value);end;
function FilePart(const Value:AnsiString):AnsiString;begin Model;Result:=SysUtils.ExtractFileName(Value);end;
function ExtensionPart(const Value:AnsiString):AnsiString;begin Model;Result:=SysUtils.ExtractFileExt(Value);end;
function FoldPath(const Value:AnsiString):AnsiString;begin Model;Result:=SysUtils.AnsiLowerCase(Value);end;
function ReplaceText(const Text,Old,New:AnsiString;Flags:TReplaceFlags):AnsiString;begin Model;Result:=StringReplace(Text,Old,New,Flags);end;
function MaskBase(const Value:AnsiString):AnsiString;begin Model;Result:=ChangeFileExt(SysUtils.ExtractFileName(Value),'');end;
function IsDiskPath(const Value:AnsiString):Boolean;begin Boundary;Result:=False;end;
procedure SetCapacity(Names:TStringList;Value:Integer);begin Model;Names.Capacity:=Value;end;
procedure ResizeWide(var Value:WideString;Count:Integer);begin Boundary;end;
constructor TPakList.Create;begin Boundary;end;
function TPakList.Item(Index:Integer):TPak;begin Boundary;Result:=nil;end;
procedure TPakList.Add(Value:TPak);begin Boundary;end;
function TPakList.RemoveLast:Integer;begin Boundary;Result:=-1;end;
constructor TPakMemory.Create;begin Model;inherited Create;end;
procedure FreeFixtureCache(Value:TPakFileStream);begin Model;if Value.Backing<>Value.Entry.Stream then FreeAndNil(Value.Backing);end;
function EntryArrayInfo:Pointer;begin Result:=TypeInfo(TPakEntries);end;
procedure CopyEntry(var Target:TPakEntry;const Source:TPakEntry);begin Target:=Source;end;
procedure XorBuffer(Buffer:Pointer;Position,Count:Int64);
type TBytes=array[0..$7FFFFFFE]of Byte;PBytes=^TBytes;
var I:Cardinal;
begin for I:=0 to Count-1 do begin PBytes(Buffer)^[I]:=PBytes(Buffer)^[I]xor XorKey[Position and $F];Position:=Position+1;end;end;
constructor TPak.Create(Collection:TPakCollection;const Name:AnsiString);
begin
 inherited Create;Names:=NativeStringsClass.Create;SetCapacity(Names,0);Names.Sorted:=True;Names.Duplicates:=dupAccept;
 Owner:=Collection;PackedMagic:=False;Table:=nil;
 if PackedMagic then Header.Magic:='PACZ'else Header.Magic:='PACK';Header.Count:=0;Header.TableOffset:=24;Stream:=nil;
 FileName:=ReplaceText(FoldPath(Name),'\\','\',[rfReplaceAll,rfIgnoreCase]);BasePath:=DirectoryPart(FileName);
end;
function TPak.Count:Integer;begin Model;Result:=Header.Count;end;
function TPak.Mode:Integer;begin Model;Result:=Header.Mode;end;
procedure TPak.Load;
var Offset:Cardinal;I:Integer;Disk:TPakDiskEntry;Handle:Integer;
begin
 Clear;Handle:=FileOpen(FileName,$20);
 if Handle<>-1 then begin
  Stream:=NativeHandleClass.Create(Handle);Stream.ReadBuffer(Header,24);
  if(AnsiString(Header.Magic)<>'PACK')and(AnsiString(Header.Magic)<>'PACZ')then begin Clear;raise Exception.Create(FileName+' - This is not Pak file');Exit;end;
  Offset:=0;SetLength(Table,Header.Count);Stream.Seek(Header.TableOffset,soBeginning);
  for I:=0 to Integer(Header.Count)-1 do begin
   Stream.Read(Disk,24);if Mode>0 then XorBuffer(@Disk,Offset,24);Inc(Offset,24);
   Table[I].Offset:=Disk.Offset;Table[I].Size:=Disk.Size;Table[I].Stream:=Stream;Table[I].Flags:=Disk.Flags;
   SetLength(Table[I].Name,Disk.NameLength);if Disk.NameLength>0 then Stream.Read(Table[I].Name[1],Disk.NameLength);
   if Mode>0 then XorBuffer(@Table[I].Name[1],Offset,Disk.NameLength);Inc(Offset,Disk.NameLength);
  end;
 end;
end;
procedure TPak.Clear;
var I:Integer;
begin
 Active:=nil;
 for I:=Count-1 downto 0 do if Table[I].Stream<>Stream then Table[I].Stream.Free;
 Table:=nil;Header.Count:=0;Header.TableOffset:=24;Stream.Free;Stream:=nil;
 if PackedMagic then Header.Magic:='PACZ'else Header.Magic:='PACK';Names.Clear;
end;
function TPak.EntryName(Index:Integer):AnsiString;begin Result:=Table[Index].Name;end;
function TPak.Normalize(const Name:AnsiString):AnsiString;
var Text:AnsiString;
begin
 Text:=ReplaceText(FoldPath(Name),'\\','\',[rfReplaceAll,rfIgnoreCase]);Result:=Text;
 if Pos(BasePath,Result)=1 then Delete(Result,1,Length(BasePath));
 if(Pos('.\',Result)<>1)and(Pos(':\',Result)=0)then Result:='.\'+Result;
end;
function TPak.Find(const Name:AnsiString):Integer;
var Key:AnsiString;I:Integer;
begin
 Result:=-1;Key:=Normalize(Name);
 if LinearSearch then begin
  for I:=Count-1 downto 0 do if EqualNames(Table[I].Name,Key)then begin Result:=I;Break;end;
 end else begin
  if Names.Count=0 then begin Names.BeginUpdate;for I:=Count-1 downto 0 do Names.AddObject(Table[I].Name,TObject(I));Names.EndUpdate;end;
  Result:=Names.IndexOf(Key);if Result<>-1 then Result:=Integer(Names.Objects[Result]);
 end;
end;
function TPak.Open(Index:Integer;Cache:Boolean):TStream;
begin if(Index<0)or(Index>Header.Count)then Result:=nil else Result:=NativeFileClass.Create(Self,Table[Index],Cache);end;
procedure TPak.ListFiles(const Mask:AnsiString;Output:TStrings);
var Path,Ext,Base,Key,KeyExt,KeyBase,FileName:AnsiString;I:Integer;
begin
 Path:=LowerPath(DirectoryPart(Mask));Ext:=LowerPath(ExtensionPart(Mask));Base:=LowerPath(MaskBase(Mask));
 for I:=0 to Count-1 do begin
  Key:=LowerPath(EntryName(I));
  if Pos(Path,Key)=1 then begin
   KeyExt:=ExtensionPart(Key);KeyBase:=MaskBase(Key);
   if((Ext='.*')or(Ext=KeyExt))and((Base='*')or(Base=KeyBase))then begin
    FileName:=FilePart(EntryName(I));if Output.IndexOf(FileName)=-1 then Output.Add(FileName);
   end;
  end;
 end;
end;
constructor TPakFileStream.Create(Owner:TPak;const Value:TPakEntry;Cache:Boolean);
begin
 Pak:=Owner;Entry:=Value;Cursor:=0;
 if Cache then begin
  Backing:=NativeMemoryClass.Create;Backing.Size:=Entry.Size;Pak.Active:=nil;
  Entry.Stream.Seek(Entry.Offset,soBeginning);Entry.Stream.ReadBuffer(TMemoryStream(Backing).Memory^,Entry.Size);
  Entry.Offset:=0;Backing.Position:=0;
 end else Backing:=Entry.Stream;
end;
function TPakFileStream.GetSize:Int64;begin Result:=Entry.Size;end;
procedure TPakFileStream.SetSize(const NewSize:Int64);begin end;
function TPakFileStream.Write(const Buffer;Count:Longint):Longint;begin Boundary;Result:=0;end;
function TPakFileStream.Read(var Buffer;Count:Longint):Longint;
begin
 if Pak.Active<>Self then begin Backing.Seek(Cursor+Entry.Offset,soBeginning);Pak.Active:=Self;end;
 if Count+Cursor>Entry.Size then Count:=Entry.Size-Cursor;
 if Count>0 then begin Result:=Backing.Read(Buffer,Count);if(Entry.Flags and 1)=1 then XorBuffer(@Buffer,Cursor,Count);Cursor:=Cursor+Result;end else Result:=0;
end;
function TPakFileStream.Seek(Offset:Longint;Origin:Word):Longint;begin Result:=Seek32(Offset,Origin);end;
function TPakFileStream.Seek(const Offset:Int64;Origin:TSeekOrigin):Int64;begin Result:=Seek64(Offset,Origin);end;
function TPakFileStream.Seek32(Offset:Longint;Origin:Word):Longint;begin Result:=Seek(Int64(Offset),TSeekOrigin(Origin));end;
function TPakFileStream.Seek64(const Offset:Int64;Origin:TSeekOrigin):Int64;
begin
 if Pak.Active=Self then Pak.Active:=nil;
 case Origin of soBeginning:Cursor:=Offset;soCurrent:Cursor:=Cursor+Offset;soEnd:Cursor:=Entry.Size+Offset;end;
 if Cursor<0 then Cursor:=0 else if Cursor>Entry.Size then Cursor:=Entry.Size;Result:=Cursor;
end;
constructor TPakCollection.Create;begin inherited Create;Items:=NativeListClass.Create;end;
procedure TPakCollection.Clear;begin Items.Clear;end;
function TPakCollection.Item(Index:Integer):TPak;begin Boundary;Result:=nil;end;
function TPakCollection.Count:Integer;begin Boundary;Result:=0;end;
function TPakCollection.Ensure(const Name:AnsiString):TPak;
begin Result:=FindPak(Name);if Result=nil then begin Result:=NativePakClass.Create(Self,Name);Items.Add(Result);Result.Load;end;end;
function TPakCollection.RemoveLast:Integer;begin Result:=Items.RemoveLast;end;
function TPakCollection.FindPak(const Name:AnsiString):TPak;
var I:Integer;Pak:TPak;
begin for I:=Count-1 downto 0 do begin Result:=Item(I);if EqualNames(Result.FileName,Name)then Exit;end;Result:=nil;end;
function TPakCollection.OpenFile(const Name:AnsiString;Cache:Boolean):TStream;
var I,Index:Integer;
begin
 if IsDiskPath(Name)then Result:=nil
 else begin
  for I:=Count-1 downto 0 do begin Index:=Item(I).Find(Name);if Index>=0 then begin Result:=Item(I).Open(Index,Cache);Exit;end;end;Result:=nil;
 end;
end;
function TPakCollection.FindFile(const Name:AnsiString):TPak;
var I:Integer;Pak:TPak;
begin for I:=Count-1 downto 0 do begin Result:=Item(I);if Result.Find(Name)>=0 then Exit;end;Result:=nil;end;
procedure TPakCollection.ListFiles(const Mask:AnsiString;Names:TStrings);
var I:Integer;
begin for I:=Count-1 downto 0 do Item(I).ListFiles(Mask,Names);end;
end.
