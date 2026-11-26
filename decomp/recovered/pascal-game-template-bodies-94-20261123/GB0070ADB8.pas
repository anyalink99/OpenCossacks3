unit GB0070ADB8;
//va=70ADB8
//size=111
//sym=TX.sub_0070ADB8
//keep=@TX.sub_0070ADB8
interface
type
TX = class(TObject)
  function dep_0051A78C(const N: string; P: Pointer): TObject;
  function sub_0070ADB8(const N: string; P: Pointer): TObject;
end;
function dep_008CEC54(const Fmt: string; const Args: array of const): string;
implementation
function TX.dep_0051A78C(const N: string; P: Pointer): TObject; begin Result := nil; end;
function dep_008CEC54(const Fmt: string; const Args: array of const): string; begin end;
function TX.sub_0070ADB8(const N: string; P: Pointer): TObject;
var PA: Pointer absolute P; S: string;
begin
  Result := dep_0051A78C(N, P);
  if Result = nil then
    S := dep_008CEC54('TXDMScript.CreateFunction(%s)', [N]);
end;
end.
