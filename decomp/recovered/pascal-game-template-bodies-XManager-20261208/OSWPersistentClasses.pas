unit OSWPersistentClasses;

{ XManager revision companion (wave 14 ANON17): a copy of the OSWVFOBuildList revision's companion below with one
  addition: TPersistentObjectList's routine 0x89E1B4, which TXEditManager.Destroy calls on its object list, as the
  static boundary dep_0089E1B4 (round 94's view of the call; GLScene's CleanAndDestroy by shape, name not evidenced).
  Nothing of this unit is installed from this layer.

  OSWVFOBuildList revision companion (wave 14 ANON15): a copy of the OSWPersistentClasses source revision
  (pascal-game-template-bodies-OSWPersistentClasses-20261207) whose TPersistentObject declares the class's virtual
  slots +0C..+3C with GLScene's names, so that TFaceGroup's own slots (OSWVectorFileObjects) keep their native
  positions; the only change is the read side of GLScene's TPersistentObjectList.Count. Nothing of this unit is
  installed from this layer.

  Source revision layer (wave 14 THUNK15): the persistence classes of the OSW fork of GLScene's PersistentClasses.

  The unit is the legacy recovered unit decomp/recovered/pascal/OSWPersistentClasses.pas with these changes:
  * TVirtualWriter's fourth virtual slot is GLScene's `WriteBoolean(Value: Boolean)` (abstract, as in the legacy
    unit's placeholder of that slot) instead of the placeholder MatchReservedSlotC;
  * TPersistentObjectList (GLScene) is declared after TPersistentObject with the fields of its accepted class
    metadata (class-metadata-witness-7: FList, FCount, FCapacity, FGrowthDelta, FOwnsItems at +08..+18, instance
    size $1C) and its constructor, the installed body 0x89DD0C revised from game-template-bodies-12;
  * the legacy scaffolding (Address_* helpers, LinkRecoveredTypes, CossacksSupport.MissingImplementation) is not
    part of the unit; TVirtualReader.ReadTypeError raises GLScene's read type error (native 0x89D6B8:
    EReadError.CreateFmt('%s, read type error', [ClassName]));
  * the file-stream factory of OSWApplicationFileIO is the boundary dep_004C32FC of the companion unit.

  The type declarations before TPersistentObject (TVirtualReader, TVirtualWriter with their real member lists,
  IPersistentObject without GUID) fix where the compiler puts TPersistentObject's interface block: the adjustor
  thunks, the int3 run of 2, the IMT (address 3 mod 4) and the IntfTable lie at the native distances from the VMT
  (DCC32 7.1/7.0 oracle, wave 14 THUNK14/THUNK15). }

{$O+}{$R-}{$Q-}{$B-}{$A8}

interface

uses Classes, SysUtils, OSWApplicationFileIO;

const
  cDefaultListGrowthDelta = 16;

type

EInvalidFileSignature = class;

IPersistentObject = interface;

TBinaryReader = class;

TBinaryWriter = class;

TPersistentObject = class;

TVirtualReader = class;

TVirtualWriter = class;

TVirtualReader = class(TObject)
  private
  FStream: TStream;
  public
  public
  constructor Create(Stream: TStream); virtual;
  public
  procedure Read(var Buf; Count: Longint); virtual; abstract;
  public
  function NextValue: TValueType; virtual; abstract;
  public
  function ReadInteger: Integer; virtual; abstract;
  public
  function ReadBoolean: Boolean; virtual; abstract;
  public
  function ReadString: AnsiString; virtual; abstract;
  public
  function ReadFloat: Extended; virtual; abstract;
  public
  procedure ReadListBegin; virtual; abstract;
  public
  procedure ReadListEnd; virtual; abstract;
  public
  function EndOfList: Boolean; virtual; abstract;
  protected
  procedure ReadTypeError;
  public
  property Stream: TStream read FStream;
end;

TVirtualWriter = class(TObject)
  private
  FStream: TStream;
  public
  public
  constructor Create(Stream: TStream); virtual;
  public
  procedure Write(const Buf; Count: Longint); virtual; abstract;
  public
  procedure WriteInteger(Value: Integer); virtual; abstract;
  procedure WriteBoolean(Value: Boolean); virtual; abstract;
  public
  procedure WriteString(const Value: AnsiString); virtual; abstract;
  public
  procedure WriteFloat(const Value: Extended); virtual; abstract;
  public
  procedure WriteListBegin; virtual; abstract;
  public
  procedure WriteListEnd; virtual; abstract;
  public
  property Stream: TStream read FStream;
end;

TVirtualReaderClass = class of TVirtualReader;

TVirtualWriterClass = class of TVirtualWriter;

IPersistentObject = interface(IInterface)
  procedure WriteToFiler(Writer: TVirtualWriter);
  procedure ReadFromFiler(Reader: TVirtualReader);
end;

TPersistentObject = class(TPersistent, IPersistentObject)
  public
  public
  procedure Assign(Source: TPersistent); override;
  public
  constructor Create; virtual;
  public
  function CreateClone: TPersistentObject; virtual;
  public
  class function FileSignature: AnsiString; virtual;
  public
  class function FileVirtualWriter: TVirtualWriterClass; virtual;
  public
  class function FileVirtualReader: TVirtualReaderClass; virtual;
  public
  procedure WriteToFiler(Writer: TVirtualWriter); virtual;
  public
  procedure ReadFromFiler(Reader: TVirtualReader); virtual;
  public
  procedure SaveToStream(Stream: TStream; WriterClass: TVirtualWriterClass = nil); virtual;
  public
  procedure LoadFromStream(Stream: TStream; ReaderClass: TVirtualReaderClass = nil); virtual;
  public
  procedure SaveToFile(const FileName: AnsiString; WriterClass: TVirtualWriterClass = nil); virtual;
  public
  procedure LoadFromFile(const FileName: AnsiString; ReaderClass: TVirtualReaderClass = nil); virtual;
  public
  function SaveToString(WriterClass: TVirtualWriterClass = nil): AnsiString; virtual;
  public
  procedure LoadFromString(const Data: AnsiString; ReaderClass: TVirtualReaderClass = nil); virtual;
  protected
  function QueryInterface(const IID: TGUID; out Obj): Longint; stdcall;
  protected
  function _AddRef: Longint; stdcall;
  protected
  function _Release: Longint; stdcall;
  public
  destructor Destroy; override;
end;

TPersistentObjectClass = class of TPersistentObject;

TPointerObjectList = array[0..MaxInt shr 3] of TObject;

PPointerObjectList = ^TPointerObjectList;

TPersistentObjectList = class(TPersistentObject)
  private
  FList: PPointerObjectList;
  FCount: Integer;
  FCapacity: Integer;
  FGrowthDelta: Integer;
  FOwnsItems: Boolean;
  public
  constructor Create; override;
  { OSWVFOBuildList revision: GLScene's Count property (read side; the native TMeshObject.BuildList reads FCount at
    +0C of the face group list directly) }
  property Count: Integer read FCount;
  { XManager revision: the list routine 0x89E1B4 (TXEditManager.Destroy) }
  procedure dep_0089E1B4;
end;

TBinaryReader = class(TVirtualReader)
  public
  public
  procedure Read(var Buf; Count: Longint); override;
  public
  function NextValue: TValueType; override;
  public
  function ReadInteger: Integer; override;
  public
  function ReadBoolean: Boolean; override;
  public
  function ReadString: AnsiString; override; abstract;
  public
  function ReadFloat: Extended; override;
  public
  procedure ReadListBegin; override;
  public
  procedure ReadListEnd; override;
  public
  function EndOfList: Boolean; override;
  private
  function ReadValue: TValueType;
end;

TBinaryWriter = class(TVirtualWriter)
  public
  public
  procedure Write(const Buf; Count: Longint); override;
  public
  procedure WriteInteger(Value: Integer); override;
  public
  procedure WriteString(const Value: AnsiString); override; abstract;
  public
  procedure WriteFloat(const Value: Extended); override;
  public
  procedure WriteListBegin; override;
  public
  procedure WriteListEnd; override;
end;

EInvalidFileSignature = class(Exception)
  public
end;

TBinaryIntegerBuffer = packed record
  Kind: TValueType;
  Value: Integer;
end;

TBinaryFloatBuffer = packed record
  Kind: TValueType;
  Value: Extended;
end;

const

cListBegin: TValueType = vaList;

cListEnd: TValueType = vaNull;

implementation

resourcestring
  cInvalidFileSignature = 'Invalid file signature'; // @addr $0089D48C

{ @routine $0089D694 TVirtualReader_Create }
constructor TVirtualReader.Create(Stream: TStream);
begin
  FStream := Stream;
end;
{ @end $0089D694 }
{ @routine $0089D6B8 TVirtualReader_ReadTypeError }
procedure TVirtualReader.ReadTypeError;
begin
  raise EReadError.CreateFmt('%s, read type error', [ClassName]);
end;
{ @end $0089D6B8 }
{ @routine $0089D718 TVirtualWriter_Create }
constructor TVirtualWriter.Create(Stream: TStream);
begin
  FStream := Stream;
end;
{ @end $0089D718 }
{ @routine $0089D73C TPersistentObject_Create }
constructor TPersistentObject.Create;
begin
  inherited Create;
end;
{ @end $0089D73C }
{ @routine $0089D774 TPersistentObject_Destroy }
destructor TPersistentObject.Destroy;
begin
  inherited Destroy;
end;
{ @end $0089D774 }
{ @routine $0089D79C TPersistentObject_Assign }
procedure TPersistentObject.Assign(Source: TPersistent);
var
  Stream: TStringStream;
begin
  if Source.ClassType = ClassType then
  begin
    Stream := TStringStream.Create('');
    try
      TPersistentObject(Source).SaveToStream(Stream);
      Stream.Position := 0;
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end
  else
    inherited Assign(Source);
end;
{ @end $0089D79C }
{ @routine $0089D82C TPersistentObject_CreateClone }
function TPersistentObject.CreateClone: TPersistentObject;
begin
  Result := TPersistentObjectClass(ClassType).Create;
  Result.Assign(Self);
end;
{ @end $0089D82C }
{ @routine $0089D84C TPersistentObject_FileSignature }
class function TPersistentObject.FileSignature: AnsiString;
begin
  Result := '';
end;
{ @end $0089D84C }
{ @routine $0089D858 TPersistentObject_FileVirtualWriter }
class function TPersistentObject.FileVirtualWriter: TVirtualWriterClass;
begin
  Result := TBinaryWriter;
end;
{ @end $0089D858 }
{ @routine $0089D860 TPersistentObject_FileVirtualReader }
class function TPersistentObject.FileVirtualReader: TVirtualReaderClass;
begin
  Result := TBinaryReader;
end;
{ @end $0089D860 }
{ @routine $0089D868 TPersistentObject_WriteToFiler }
procedure TPersistentObject.WriteToFiler(Writer: TVirtualWriter);
begin
end;
{ @end $0089D868 }
{ @routine $0089D86C TPersistentObject_ReadFromFiler }
procedure TPersistentObject.ReadFromFiler(Reader: TVirtualReader);
begin
end;
{ @end $0089D86C }
{ @routine $0089D944 TPersistentObject_QueryInterface }
function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): Longint; stdcall;
begin
  if GetInterface(IID, Obj) then
    Result := 0
  else
    Result := Longint($80004002);
end;
{ @end $0089D944 }
{ @routine $0089D96C TPersistentObject__AddRef }
function TPersistentObject._AddRef: Longint; stdcall;
begin
  Result := 1;
end;
{ @end $0089D96C }
{ @routine $0089D978 TPersistentObject__Release }
function TPersistentObject._Release: Longint; stdcall;
begin
  Result := 0;
end;
{ @end $0089D978 }
{ @routine $0089D984 TPersistentObject_SaveToStream }
procedure TPersistentObject.SaveToStream(Stream: TStream; WriterClass: TVirtualWriterClass);
var
  Signature: AnsiString;
  Writer: TVirtualWriter;
begin
  if WriterClass = nil then
    WriterClass := TBinaryWriter;
  Writer := WriterClass.Create(Stream);
  try
    if FileSignature <> '' then
    begin
      Signature := FileSignature;
      Writer.Write(Signature[1], Length(Signature));
    end;
    WriteToFiler(Writer);
  finally
    Writer.Free;
  end;
end;
{ @end $0089D984 }
{ @routine $0089DA50 TPersistentObject_LoadFromStream }
procedure TPersistentObject.LoadFromStream(Stream: TStream; ReaderClass: TVirtualReaderClass);
var
  Signature: AnsiString;
  Reader: TVirtualReader;
begin
  if ReaderClass = nil then
    ReaderClass := TBinaryReader;
  Reader := ReaderClass.Create(Stream);
  try
    if FileSignature <> '' then
    begin
      SetLength(Signature, Length(FileSignature));
      Reader.Read(Signature[1], Length(FileSignature));
      if Signature <> FileSignature then
        raise EInvalidFileSignature.Create(cInvalidFileSignature);
    end;
    ReadFromFiler(Reader);
  finally
    Reader.Free;
  end;
end;
{ @end $0089DA50 }
{ @routine $0089DB78 TPersistentObject_SaveToFile }
procedure TPersistentObject.SaveToFile(const FileName: AnsiString; WriterClass: TVirtualWriterClass);
var
  Stream: TStream;
begin
  if WriterClass = nil then
    WriterClass := FileVirtualWriter;
  Stream := dep_004C32FC(FileName, $FFFF);
  try
    SaveToStream(Stream, WriterClass);
  finally
    Stream.Free;
  end;
end;
{ @end $0089DB78 }
{ @routine $0089DBE0 TPersistentObject_LoadFromFile }
procedure TPersistentObject.LoadFromFile(const FileName: AnsiString; ReaderClass: TVirtualReaderClass);
var
  Stream: TStream;
begin
  if ReaderClass = nil then
    ReaderClass := FileVirtualReader;
  Stream := dep_004C32FC(FileName, $20);
  try
    LoadFromStream(Stream, ReaderClass);
  finally
    Stream.Free;
  end;
end;
{ @end $0089DBE0 }
{ @routine $0089DC48 TPersistentObject_SaveToString }
function TPersistentObject.SaveToString(WriterClass: TVirtualWriterClass): AnsiString;
var
  Stream: TStringStream;
begin
  Stream := TStringStream.Create('');
  try
    SaveToStream(Stream, WriterClass);
    Result := Stream.DataString;
  finally
    Stream.Free;
  end;
end;
{ @end $0089DC48 }
{ @routine $0089DCB4 TPersistentObject_LoadFromString }
procedure TPersistentObject.LoadFromString(const Data: AnsiString; ReaderClass: TVirtualReaderClass);
var
  Stream: TStringStream;
begin
  Stream := TStringStream.Create(Data);
  try
    LoadFromStream(Stream, ReaderClass);
  finally
    Stream.Free;
  end;
end;
{ @end $0089DCB4 }
{ @routine $0089DD0C TPersistentObjectList_Create }
constructor TPersistentObjectList.Create;
begin
  FOwnsItems := True;
  inherited Create;
  FGrowthDelta := cDefaultListGrowthDelta;
end;
{ @end $0089DD0C }
procedure TPersistentObjectList.dep_0089E1B4; begin end;
{ @routine $0089E618 TBinaryReader_Read }
procedure TBinaryReader.Read(var Buf; Count: Longint);
begin
  Stream.Read(Buf, Count);
end;
{ @end $0089E618 }
{ @routine $0089E624 TBinaryReader_ReadValue }
function TBinaryReader.ReadValue: TValueType;
begin
  Stream.Read(Result, 1);
end;
{ @end $0089E624 }
{ @routine $0089E63C TBinaryReader_NextValue }
function TBinaryReader.NextValue: TValueType;
var
  Position: Int64;
begin
  Position := Stream.Position;
  Result := ReadValue;
  Stream.Position := Position;
end;
{ @end $0089E63C }
{ @routine $0089E674 TBinaryReader_ReadInteger }
function TBinaryReader.ReadInteger: Integer;
var
  Small: Shortint;
  Medium: Smallint;
begin
  case ReadValue of
    vaInt8: begin Read(Small, 1); Result := Small; end;
    vaInt16: begin Read(Medium, 2); Result := Medium; end;
    vaInt32: Read(Result, 4);
  else
    Result := 0;
    ReadTypeError;
  end;
end;
{ @end $0089E674 }
{ @routine $0089E6E8 TBinaryReader_ReadBoolean }
function TBinaryReader.ReadBoolean: Boolean;
begin
  case ReadValue of
    vaTrue: begin Result := True; Exit; end;
    vaFalse: begin Result := False; Exit; end;
  else
    ReadTypeError;
    Result := False;
  end;
end;
{ @end $0089E6E8 }
{ @routine $0089E8AC TBinaryReader_ReadFloat }
function TBinaryReader.ReadFloat: Extended;
begin
  if ReadValue = vaExtended then
    Read(Result, SizeOf(Result))
  else
    ReadTypeError;
end;
{ @end $0089E8AC }
{ @routine $0089E8DC TBinaryReader_ReadListBegin }
procedure TBinaryReader.ReadListBegin;
begin
  if ReadValue <> vaList then
    ReadTypeError;
end;
{ @end $0089E8DC }
{ @routine $0089E8F4 TBinaryReader_ReadListEnd }
procedure TBinaryReader.ReadListEnd;
begin
  if ReadValue <> vaNull then
    ReadTypeError;
end;
{ @end $0089E8F4 }
{ @routine $0089E90C TBinaryReader_EndOfList }
function TBinaryReader.EndOfList: Boolean;
begin
  Result := NextValue = vaNull;
end;
{ @end $0089E90C }
{ @routine $0089E920 TBinaryWriter_Write }
procedure TBinaryWriter.Write(const Buf; Count: Longint);
begin
  Stream.Write(Buf, Count);
end;
{ @end $0089E920 }
{ @routine $0089E92C TBinaryWriter_WriteInteger }
procedure TBinaryWriter.WriteInteger(Value: Integer);
var
  Buffer: TBinaryIntegerBuffer;
begin
  Buffer.Value := Value;
  if (Value >= -128) and (Value <= 127) then
  begin
    Buffer.Kind := vaInt8;
    Write(Buffer, 2);
  end
  else if (Value >= -32768) and (Value <= 32767) then
  begin
    Buffer.Kind := vaInt16;
    Write(Buffer, 3);
  end
  else
  begin
    Buffer.Kind := vaInt32;
    Write(Buffer, 5);
  end;
end;
{ @end $0089E92C }
{ @routine $0089EA1C TBinaryWriter_WriteFloat }
procedure TBinaryWriter.WriteFloat(const Value: Extended);
var
  Buffer: TBinaryFloatBuffer;
begin
  Buffer.Kind := vaExtended;
  Buffer.Value := Value;
  Write(Buffer, SizeOf(Buffer));
end;
{ @end $0089EA1C }
{ @routine $0089EA50 TBinaryWriter_WriteListBegin }
procedure TBinaryWriter.WriteListBegin;
begin
  Write(cListBegin, 1);
end;
{ @end $0089EA50 }
{ @routine $0089EA64 TBinaryWriter_WriteListEnd }
procedure TBinaryWriter.WriteListEnd;
begin
  Write(cListEnd, 1);
end;
{ @end $0089EA64 }

end.
