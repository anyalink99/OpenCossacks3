unit GB0053F620;
interface
type
TX = class(TObject)
  procedure dep_0053EEDC(const S: WideString; var A: Single; var B: Single);
  function sub_0053F620(C: WideChar): Single;
end;
implementation
procedure TX.dep_0053EEDC(const S: WideString; var A: Single; var B: Single); begin end;
function TX.sub_0053F620(C: WideChar): Single;
var A, B: Single;
begin
  dep_0053EEDC(C, A, B);
  Result := A;
end;
end.
