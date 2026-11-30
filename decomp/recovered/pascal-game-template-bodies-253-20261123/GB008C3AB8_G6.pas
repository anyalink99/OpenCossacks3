unit GB008C3AB8_G6;
//KEY 008C3AB8
//SYM sub_008C3AB8
//NOTE hand-written: finds the open AIX editor form of an object in the editors list (OSW TPersistentObjectList, FList/FCount read directly) or takes the shared editor and opens the object in it; TAIXEditor with its fields at +504/+510, the same loop form as the accepted sibling 008C3B18
interface
uses Classes;
type
  TPointerObjectList = array[0..MaxInt shr 3] of TObject;
  PPointerObjectList = ^TPointerObjectList;

  { OSWPersistentClasses (GLScene PersistentClasses port) }
  TPersistentObject = class(TPersistent, IInterface)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  end;

  TPersistentObjectList = class(TPersistentObject)
  private
    FList: PPointerObjectList;
    FCount: Integer;
    FCapacity: Integer;
    FGrowthDelta: Integer;
    FOwnsItems: Boolean;
  public
    property List: PPointerObjectList read FList;
    property Count: Integer read FCount;
  end;

  { frmAIXEditor.TAIXEditor, the script editor form (TForm descendant, VMT 008C25A8, instance size 534);
    declared from TObject because the VCL form units do not link in the probe library }
  TAIXEditor = class(TObject)
  private
    F04: array[$04..$503] of Byte;     // 04..503: TForm fields and the published components (2F8..4EB), not used here
    FEditedObject: TObject;            // 504
    F508: array[$508..$50F] of Byte;   // 508..50F: not identified here
    FEditMode: Integer;                // 510
  public
    procedure dep_008C3F78(AObject: TObject);
  end;

function sub_008C3AB8(AObject: TObject; AMode: Integer): TAIXEditor;
function dep_008C39D0: TAIXEditor;
var dep_009059C0: TPersistentObjectList;

implementation

function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
procedure TAIXEditor.dep_008C3F78(AObject: TObject); begin end;
function dep_008C39D0: TAIXEditor; begin Result := nil; end;

function sub_008C3AB8(AObject: TObject; AMode: Integer): TAIXEditor;
var
  I: Integer;
begin
  Result := nil;
  if dep_009059C0 <> nil then
    for I := 0 to dep_009059C0.Count - 1 do
      if AObject = TAIXEditor(dep_009059C0.List^[I]).FEditedObject then
      begin
        Result := TAIXEditor(dep_009059C0.List^[I]);
        Break;
      end;
  if Result = nil then
  begin
    Result := dep_008C39D0;
    Result.FEditMode := AMode;
    Result.dep_008C3F78(AObject);
  end;
end;

end.
