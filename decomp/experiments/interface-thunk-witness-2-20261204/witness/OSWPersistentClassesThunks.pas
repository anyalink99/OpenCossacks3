unit OSWPersistentClassesThunks;

{ Interface thunk witness (interface-thunk-witness-2-20261204, owner decision V1): OSWPersistentClasses.TPersistentObject
  as declared by the accepted base unit decomp/recovered/pascal/OSWPersistentClasses.pas (parent TPersistent,
  IPersistentObject without GUID, the virtual methods in declaration order: WriteToFiler/ReadFromFiler are VMT slots
  $20/$24, which the native thunks dispatch through), with QueryInterface/_AddRef/_Release resolved to the dep_<VA>
  boundaries of the installed bodies (legacy layer names TPersistentObject_QueryInterface, ..., 0x89D944, 0x89D96C,
  0x89D978). TVirtualReader/TVirtualWriter are declared for the parameter types (as class-metadata-witness-7). }

interface

uses Classes;

type
  TVirtualReader = class(TObject)
  private
    FStream: TStream;
  end;

  TVirtualWriter = class(TObject)
  private
    FStream: TStream;
  end;

  TVirtualReaderClass = class of TVirtualReader;
  TVirtualWriterClass = class of TVirtualWriter;

  IPersistentObject = interface(IInterface)
    procedure WriteToFiler(Writer: TVirtualWriter);
    procedure ReadFromFiler(Reader: TVirtualReader);
  end;

  TPersistentObject = class(TPersistent, IPersistentObject)
  public
    procedure Assign(Source: TPersistent); override;
    constructor Create; virtual;
    function CreateClone: TPersistentObject; virtual;
    class function FileSignature: AnsiString; virtual;
    class function FileVirtualWriter: TVirtualWriterClass; virtual;
    class function FileVirtualReader: TVirtualReaderClass; virtual;
    procedure WriteToFiler(Writer: TVirtualWriter); virtual;
    procedure ReadFromFiler(Reader: TVirtualReader); virtual;
  protected
    function IPersistentObject.QueryInterface = dep_0089D944;
    function IPersistentObject._AddRef = dep_0089D96C;
    function IPersistentObject._Release = dep_0089D978;
    function dep_0089D944(const IID: TGUID; out Obj): Longint; stdcall;
    function dep_0089D96C: Longint; stdcall;
    function dep_0089D978: Longint; stdcall;
  end;

implementation

procedure TPersistentObject.Assign(Source: TPersistent); begin end;
constructor TPersistentObject.Create; begin end;
function TPersistentObject.CreateClone: TPersistentObject; begin end;
class function TPersistentObject.FileSignature: AnsiString; begin end;
class function TPersistentObject.FileVirtualWriter: TVirtualWriterClass; begin end;
class function TPersistentObject.FileVirtualReader: TVirtualReaderClass; begin end;
procedure TPersistentObject.WriteToFiler(Writer: TVirtualWriter); begin end;
procedure TPersistentObject.ReadFromFiler(Reader: TVirtualReader); begin end;
function TPersistentObject.dep_0089D944(const IID: TGUID; out Obj): Longint; begin end;
function TPersistentObject.dep_0089D96C: Longint; begin end;
function TPersistentObject.dep_0089D978: Longint; begin end;

end.
