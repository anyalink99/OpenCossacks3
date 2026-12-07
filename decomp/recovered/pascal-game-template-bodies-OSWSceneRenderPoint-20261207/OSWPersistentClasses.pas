unit OSWPersistentClasses;

{ Seventh route (class-metadata-witness-7): the persistence classes of the OSW fork (GLScene PersistentClasses), as
  far as the class metadata of the persistent object lists needs them (the base Pascal layer's unit of this name
  declares TPersistentObject but not TPersistentObjectList).

  TPersistentObject implements IPersistentObject, an interface without GUID (the native IntfTable entry has a zero
  GUID, IOffset 4 and five vtable slots), through method resolution clauses to dep_<VA> boundaries of the installed
  bodies (owner decision V1): QueryInterface/_AddRef/_Release (stdcall bodies 0x89D944, 0x89D96C, 0x89D978, the
  native static thunks' targets) and WriteToFiler/ReadFromFiler (0x89D868, 0x89D86C: the class's own VMT entries
  that the native thunks dispatch to through VMT offsets $20/$24). TVirtualReader/TVirtualWriter are declared for the
  interface's parameter types (field FStream, GLScene). Field names of GLScene TPersistentObjectList; FOwnsItems is
  the name the accepted template-bodies layers give the fork's Boolean (GCOSWPersistentClasses_G6).
  XHeightField revision: TPersistentObjectList.dep_0089E1B4 is the boundary of the installed list method 0x89E1B4
  (IDR OSWPersistentClasses.sub_0089E1B4) that TXHeightFieldCacheInfo.Destroy calls on its two lists. }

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

  IPersistentObject = interface(IInterface)
    procedure WriteToFiler(Writer: TVirtualWriter);
    procedure ReadFromFiler(Reader: TVirtualReader);
  end;

  TPersistentObject = class(TPersistent, IPersistentObject)
  protected
    function IPersistentObject.QueryInterface = dep_0089D944;
    function IPersistentObject._AddRef = dep_0089D96C;
    function IPersistentObject._Release = dep_0089D978;
    procedure IPersistentObject.WriteToFiler = dep_0089D868;
    procedure IPersistentObject.ReadFromFiler = dep_0089D86C;
    function dep_0089D944(const IID: TGUID; out Obj): HResult; stdcall;
    function dep_0089D96C: Integer; stdcall;
    function dep_0089D978: Integer; stdcall;
    procedure dep_0089D868(Writer: TVirtualWriter);
    procedure dep_0089D86C(Reader: TVirtualReader);
  end;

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
    procedure dep_0089E1B4;
  end;

implementation

function TPersistentObject.dep_0089D944(const IID: TGUID; out Obj): HResult; begin end;
function TPersistentObject.dep_0089D96C: Integer; begin end;
function TPersistentObject.dep_0089D978: Integer; begin end;
procedure TPersistentObject.dep_0089D868(Writer: TVirtualWriter); begin end;
procedure TPersistentObject.dep_0089D86C(Reader: TVirtualReader); begin end;
procedure TPersistentObjectList.dep_0089E1B4; begin end;

end.
