unit SysUtils;
// Imported stock Delphi 7 ABI; implementations remain in the original DCUs.
interface
type
  Exception = class(TObject) // @size $0C
    constructor Create(const Msg: AnsiString); // @addr $00410DD4
  end;
function SameText(const S1, S2: AnsiString): Boolean; // @addr 0x0040BE30
function Format(const Fmt: AnsiString; const Args: array of const): AnsiString; // @addr 0x0040DDF8 @ida "void __usercall $name(char *Fmt@<eax>, void *Args@<edx>, int High@<ecx>, char **Result);"
implementation
end.
