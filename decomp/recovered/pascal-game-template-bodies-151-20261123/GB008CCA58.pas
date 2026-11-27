unit GB008CCA58;
interface
type
IFoo = interface
end;
TC008CA240 = class(TObject, IFoo)
  Pad0: array[0..$3BC-5] of Byte;
  constructor dep_008CB594(AOwner: TObject);
  function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
  function _AddRef: Integer; stdcall;
  function _Release: Integer; stdcall;
end;
var
  dep_009059D0: TC008CA240;
procedure sub_008CCA58;
implementation
constructor TC008CA240.dep_008CB594(AOwner: TObject); begin end;
function TC008CA240.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TC008CA240._AddRef: Integer; begin Result := 0; end;
function TC008CA240._Release: Integer; begin Result := 0; end;
procedure dep_0051B69C(const I: IFoo); begin end;
procedure sub_008CCA58;
begin end;
initialization
  dep_009059D0 := TC008CA240.dep_008CB594(nil);
  dep_0051B69C(dep_009059D0);
end.
