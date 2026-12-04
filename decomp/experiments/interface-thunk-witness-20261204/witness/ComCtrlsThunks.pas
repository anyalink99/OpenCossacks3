unit ComCtrlsThunks;

{ Interface thunk witness (interface-thunk-witness-20261204, owner decision V1): ComCtrls.TComboBoxExEnumerator (an
  implementation-section class of the Delphi 7.1 ComCtrls.pas: fields, parent, IEnumString) with every IEnumString
  method resolved to the dep_<VA> boundary of the installed body that the native thunk jumps to. }

interface

uses ActiveX, ComCtrls;

type
  TComboBoxExEnumerator = class(TInterfacedObject, IEnumString)
  private
    FItems: TComboExItems;
    FCurrentIndex: Integer;
  protected
    function IEnumString.QueryInterface = dep_004076C8;
    function IEnumString._AddRef = dep_004076F0;
    function IEnumString._Release = dep_00407704;
    function IEnumString.Next = dep_004607DC;
    function IEnumString.Skip = dep_004608C8;
    function IEnumString.Reset = dep_004608B4;
    function IEnumString.Clone = dep_0046072C;
    function dep_004076C8(const IID: TGUID; out Obj): HResult; stdcall;
    function dep_004076F0: Integer; stdcall;
    function dep_00407704: Integer; stdcall;
    function dep_004607DC(celt: Integer; out elt; pceltFetched: PLongint): HRESULT; stdcall;
    function dep_004608C8(celt: Integer): HRESULT; stdcall;
    function dep_004608B4: HRESULT; stdcall;
    function dep_0046072C(out enm: IEnumString): HRESULT; stdcall;
  end;

implementation

function TComboBoxExEnumerator.dep_004076C8(const IID: TGUID; out Obj): HResult; begin end;
function TComboBoxExEnumerator.dep_004076F0: Integer; begin end;
function TComboBoxExEnumerator.dep_00407704: Integer; begin end;
function TComboBoxExEnumerator.dep_004607DC(celt: Integer; out elt; pceltFetched: PLongint): HRESULT; begin end;
function TComboBoxExEnumerator.dep_004608C8(celt: Integer): HRESULT; begin end;
function TComboBoxExEnumerator.dep_004608B4: HRESULT; begin end;
function TComboBoxExEnumerator.dep_0046072C(out enm: IEnumString): HRESULT; begin end;

end.
