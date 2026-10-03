unit OSWPersistentClasses;
// Binary-derived object/persistence ABI. GLPersistentClasses supplies semantic
// clues, not target-version proof: this engine uses virtual, not dynamic,
// persistence methods. Unimplemented methods remain explicit workbench stubs.
interface
uses Classes, SysUtils, OSWApplicationFileIO;
type
  TVirtualReader = class(TObject) // @size $08
  private
    FStream: TStream; // @offset $04
  protected
    procedure ReaderError; // @addr $0089D6B8
  public
    constructor Create(Stream: TStream); virtual; // @addr $0089D694 @slot $00
    procedure Read(var Buf; Count: Longint); virtual; abstract; // @slot $04
    function NextValue: TValueType; virtual; abstract; // @slot $08
    function ReadInteger: Integer; virtual; abstract; // @slot $0C
    function ReadBoolean: Boolean; virtual; abstract; // @slot $10
    function ReadString: AnsiString; virtual; abstract; // @slot $14
    function ReadFloat: Extended; virtual; abstract; // @slot $18
    procedure ReadListBegin; virtual; abstract; // @slot $1C
    procedure ReadListEnd; virtual; abstract; // @slot $20
    function EndOfList: Boolean; virtual; abstract; // @slot $24
    property Stream: TStream read FStream;
  end;
  TVirtualWriter = class(TObject) // @size $08
  private
    FStream: TStream; // @offset $04
  public
    constructor Create(Stream: TStream); virtual; // @addr $0089D718 @slot $00
    procedure Write(const Buf; Count: Longint); virtual; abstract; // @slot $04
    procedure WriteInteger(Value: Integer); virtual; abstract; // @slot $08
    procedure WriteBoolean(Value: Boolean); virtual; abstract; // @slot $0C
    procedure WriteString(const Value: AnsiString); virtual; abstract; // @slot $10
    procedure WriteFloat(const Value: Extended); virtual; abstract; // @slot $14
    procedure WriteListBegin; virtual; abstract; // @slot $18
    procedure WriteListEnd; virtual; abstract; // @slot $1C
    property Stream: TStream read FStream;
  end;
  TVirtualReaderClass = class of TVirtualReader;
  TVirtualWriterClass = class of TVirtualWriter;
  IPersistentObject = interface(IInterface)
    procedure WriteToFiler(Writer: TVirtualWriter);
    procedure ReadFromFiler(Reader: TVirtualReader);
  end;
  TPersistentObject = class(TPersistent, IPersistentObject) // @size $08 @interfaceoffsets "IPersistentObject=$04"
  protected
    function QueryInterface(const IID: TGUID; out Obj): Longint; stdcall; // @addr $0089D944 @ida "int __stdcall $name(TPersistentObject *Self, const TGUID *IID, void *Obj);"
    function _AddRef: Longint; stdcall; // @addr $0089D96C @ida "int __stdcall $name(TPersistentObject *Self);"
    function _Release: Longint; stdcall; // @addr $0089D978 @ida "int __stdcall $name(TPersistentObject *Self);"
  public
    constructor Create; virtual; // @addr $0089D73C @slot $0C
    destructor Destroy; override; // @addr $0089D774
    procedure Assign(Source: TPersistent); override; // @addr $0089D79C @slot $08
    function CreateClone: TPersistentObject; virtual; // @addr $0089D82C @slot $10
    class function FileSignature: AnsiString; virtual; // @addr $0089D84C @slot $14
    class function FileVirtualWriter: TVirtualWriterClass; virtual; // @addr $0089D858 @slot $18
    class function FileVirtualReader: TVirtualReaderClass; virtual; // @addr $0089D860 @slot $1C
    procedure WriteToFiler(Writer: TVirtualWriter); virtual; // @addr $0089D868 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); virtual; // @addr $0089D86C @slot $24
    procedure SaveToStream(Stream: TStream; WriterClass: TVirtualWriterClass = nil); virtual; // @addr $0089D984 @slot $28
    procedure LoadFromStream(Stream: TStream; ReaderClass: TVirtualReaderClass = nil); virtual; // @addr $0089DA50 @slot $2C
    procedure SaveToFile(const FileName: AnsiString; WriterClass: TVirtualWriterClass = nil); virtual; // @addr $0089DB78 @slot $30
    procedure LoadFromFile(const FileName: AnsiString; ReaderClass: TVirtualReaderClass = nil); virtual; // @addr $0089DBE0 @slot $34
    function SaveToString(WriterClass: TVirtualWriterClass = nil): AnsiString; virtual; // @addr $0089DC48 @slot $38
    procedure LoadFromString(const Data: AnsiString; ReaderClass: TVirtualReaderClass = nil); virtual; // @addr $0089DCB4 @slot $3C
  end;
  TPersistentObjectClass = class of TPersistentObject;
  TBinaryReader = class(TVirtualReader) // @size $08
  private
    function ReadValue: TValueType; // @addr $0089E624
  public
    procedure Read(var Buf; Count: Longint); override; // @addr $0089E618 @slot $04
    function NextValue: TValueType; override; // @addr $0089E63C @slot $08
    function ReadInteger: Integer; override; // @addr $0089E674 @slot $0C
    function ReadBoolean: Boolean; override; // @addr $0089E6E8 @slot $10
    function ReadString: AnsiString; override; // @addr $0089E710 @slot $14
    function ReadFloat: Extended; override; // @addr $0089E8AC @slot $18
    procedure ReadListBegin; override; // @addr $0089E8DC @slot $1C
    procedure ReadListEnd; override; // @addr $0089E8F4 @slot $20
    function EndOfList: Boolean; override; // @addr $0089E90C @slot $24
  end;
  TBinaryWriter = class(TVirtualWriter) // @size $08
  public
    procedure Write(const Buf; Count: Longint); override; // @addr $0089E920 @slot $04
    procedure WriteInteger(Value: Integer); override; // @addr $0089E92C @slot $08
    procedure WriteBoolean(Value: Boolean); override; // @addr $0089E988 @slot $0C
    procedure WriteString(const Value: AnsiString); override; // @addr $0089E9A0 @slot $10
    procedure WriteFloat(const Value: Extended); override; // @addr $0089EA1C @slot $14
    procedure WriteListBegin; override; // @addr $0089EA50 @slot $18
    procedure WriteListEnd; override; // @addr $0089EA64 @slot $1C
  end;
  EInvalidFileSignature = class(Exception) // @size $0C
  end;
  TBinaryIntegerBuffer = packed record // @size $05
    Kind: TValueType; // @offset $00
    Value: Integer; // @offset $01
  end;
  TBinaryFloatBuffer = packed record // @size $0B
    Kind: TValueType; // @offset $00
    Value: Extended; // @offset $01
  end;
const
  cListBegin: TValueType = vaList; // @addr $008FB458
  cListEnd: TValueType = vaNull; // @addr $008FB45C
implementation
resourcestring
  cInvalidFileSignature = 'Invalid file signature'; // @addr $0089D48C
{ @routine $0089D694 TVirtualReader_Create }
constructor TVirtualReader.Create(Stream: TStream);
begin
  FStream := Stream;
end;
{ @end $0089D694 }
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
  Stream := CreateFileStream(FileName, $FFFF);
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
  Stream := CreateFileStream(FileName, $20);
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
    ReaderError;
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
    ReaderError;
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
    ReaderError;
end;
{ @end $0089E8AC }
{ @routine $0089E8DC TBinaryReader_ReadListBegin }
procedure TBinaryReader.ReadListBegin;
begin
  if ReadValue <> vaList then
    ReaderError;
end;
{ @end $0089E8DC }
{ @routine $0089E8F4 TBinaryReader_ReadListEnd }
procedure TBinaryReader.ReadListEnd;
begin
  if ReadValue <> vaNull then
    ReaderError;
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
