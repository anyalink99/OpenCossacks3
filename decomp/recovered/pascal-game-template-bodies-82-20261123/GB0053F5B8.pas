unit GB0053F5B8;
interface
type
TX = class(TObject)
  procedure dep_0053F068(const S: AnsiString; var A: Single; var B: Single);
  function sub_0053F5B8(C: Char): Single;
end;
implementation
procedure TX.dep_0053F068(const S: AnsiString; var A: Single; var B: Single); begin end;
function TX.sub_0053F5B8(C: Char): Single;
var A, B: Single;
begin
  dep_0053F068(C, A, B);
  Result := A;
end;
end.
