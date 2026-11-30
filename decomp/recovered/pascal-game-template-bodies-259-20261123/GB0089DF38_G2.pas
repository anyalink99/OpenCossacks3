{$H+,I-,R-,O+,W-}
unit GB0089DF38_G2;
interface
uses Classes;
type
  TPointerObjectList = array [0..MaxInt shr 3] of TObject;
  PPointerObjectList = ^TPointerObjectList;
  { OSWPersistentClasses: port of GLScene PersistentClasses }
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
  public
    function IndexOf(Item: TObject): Integer;
  end;
implementation
function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;

function TPersistentObjectList.IndexOf(Item: TObject): Integer;
var
	c : Integer;
	p : ^TObject;
begin
	if FCount<=0 then
		Result:=-1
	else begin
		c:=FCount;
		p:=@FList^[0];
		asm
			mov eax, Item;
			mov ecx, c;
			mov edx, ecx;
			push edi;
			mov edi, p;
			repne scasd;
			je @@FoundIt
			mov edx, -1;
			jmp @@SetResult;
		@@FoundIt:
			sub edx, ecx;
			dec edx;
		@@SetResult:
			mov Result, edx;
			pop edi;
		end;
	end;
end;
end.
