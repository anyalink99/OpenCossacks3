unit VariantsThunks;

{ Interface thunk witness (interface-thunk-witness-2-20261204, owner decision V1): Variants.TCustomVariantType as
  declared by the stock Delphi 7.1 Variants.pas (parent TObject, FVarType, IInterface, QueryInterface as its first virtual method, which the native
  thunk dispatches through VMT slot 0), with _AddRef/_Release resolved to the dep_<VA> boundaries of the installed
  bodies the native thunks jump to (0x420784, 0x420790). }

interface

type
  TCustomVariantType = class(TObject, IInterface)
  private
    FVarType: TVarType;
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; virtual; stdcall;
    function IInterface._AddRef = dep_00420784;
    function IInterface._Release = dep_00420790;
    function dep_00420784: Integer; stdcall;
    function dep_00420790: Integer; stdcall;
  end;

implementation

function TCustomVariantType.QueryInterface(const IID: TGUID; out Obj): HResult; begin end;
function TCustomVariantType.dep_00420784: Integer; begin end;
function TCustomVariantType.dep_00420790: Integer; begin end;

end.
