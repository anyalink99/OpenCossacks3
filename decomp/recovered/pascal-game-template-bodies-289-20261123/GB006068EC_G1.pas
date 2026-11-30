unit GB006068EC_G1;
{ ComObj.CreateOleObject (Delphi 7 RTL Source/Rtl/Common/ComObj.pas), callees as dep_<VA> }
interface
uses Windows, ActiveX;
function dep_006066C8(const ProgID: string): TGUID; {ComObj.ProgIDToClassID}
procedure dep_00606684(Result: HResult); {ComObj.OleCheck}
function dep_00421B88(const clsid: TCLSID; unkOuter: IUnknown; dwClsContext: Longint;
  const iid: TIID; out pv): HResult; stdcall; {ole32.CoCreateInstance}
function CreateOleObject(const ClassName: string): IDispatch;
implementation
function dep_006066C8(const ProgID: string): TGUID; begin FillChar(Result, SizeOf(Result), 0); end;
procedure dep_00606684(Result: HResult); begin end;
function dep_00421B88(const clsid: TCLSID; unkOuter: IUnknown; dwClsContext: Longint;
  const iid: TIID; out pv): HResult; begin Result := 0; end;
function CreateOleObject(const ClassName: string): IDispatch;
var
  ClassID: TCLSID;
begin
  ClassID := dep_006066C8(ClassName);
  dep_00606684(dep_00421B88(ClassID, nil, CLSCTX_INPROC_SERVER or
    CLSCTX_LOCAL_SERVER, IDispatch, Result));
end;
end.
