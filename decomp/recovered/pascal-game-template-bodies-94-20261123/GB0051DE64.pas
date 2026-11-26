unit GB0051DE64;
//va=51DE64
//size=21
//sym=sub_0051DE64
//keep=@sub_0051DE64
interface
function sub_0051DE64(const A, B: string): Boolean; stdcall;
implementation
function sub_0051DE64(const A, B: string): Boolean; stdcall;
begin
  Result := A > B;
end;
end.
