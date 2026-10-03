unit System;
// Stock D7 ABI declarations. The imported DCU remains the implementation.
interface
type
  TClass = class of TObject;
  ShortString = array[0..255] of Char;
  TObject = class // @partial @size 0x04
    constructor Create; // @addr 0x00404544
    procedure Free; // @addr 0x00404574
    function ClassType: TClass; // @addr 0x004044B8
    class function ClassName: ShortString; // @addr 0x004044C4 @ida "void __usercall $name(void *Self@<eax>, char *Result@<edx>);"
    class function InheritsFrom(AClass: TClass): Boolean; // @addr 0x004047AC
  end;
// Native and D7 probe both implement this intrinsic as 8B10 FF52F8 C3:
// dispatch TObject.FreeInstance through VMT[-8]. Declaration is ABI identity,
// not a replacement implementation or a claim to have recovered RTL source.
procedure ClassDestroy(Self: TObject); // @addr 0x0040493C
procedure LStrFromString(var Dest: AnsiString; const Source: ShortString); // @addr 0x00405664
procedure LStrCat3(var Dest: AnsiString; S1, S2: AnsiString); // @addr 0x0040570C
implementation
end.
