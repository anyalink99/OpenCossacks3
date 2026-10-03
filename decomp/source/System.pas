unit System;
// Stock D7 ABI declarations. The imported DCU remains the implementation.
interface
type
  TResStringRec = record // @size $08
    Module: Pointer; // @offset 0
    Identifier: Integer; // @offset 4
  end;
  PResStringRec = ^TResStringRec;
  TGUID = record // @size $10
    D1: Longword; // @offset 0
    D2: Word; // @offset 4
    D3: Word; // @offset 6
    D4: array[0..7] of Byte; // @offset 8
  end;
  IInterface = interface
    ['{00000000-0000-0000-C000-000000000046}']
    function QueryInterface(const IID: TGUID; out Obj): Longint; stdcall;
    function _AddRef: Longint; stdcall;
    function _Release: Longint; stdcall;
  end;
  TClass = class of TObject;
  ShortString = array[0..255] of Char;
  TObject = class // @partial @size 0x04
    constructor Create; // @addr 0x00404544
    procedure Free; // @addr 0x00404574
    function ClassType: TClass; // @addr 0x004044B8
    function GetInterface(const IID: TGUID; out Obj): Boolean; // @addr $00404628
    class function ClassName: ShortString; // @addr 0x004044C4 @ida "void __usercall $name(void *Self@<eax>, char *Result@<edx>);"
    class function InheritsFrom(AClass: TClass): Boolean; // @addr 0x004047AC
  end;
// Native and D7 probe both implement this intrinsic as 8B10 FF52F8 C3:
// dispatch TObject.FreeInstance through VMT[-8]. Declaration is ABI identity,
// not a replacement implementation or a claim to have recovered RTL source.
procedure ClassDestroy(Self: TObject); // @addr 0x0040493C
procedure LStrFromString(var Dest: AnsiString; const Source: ShortString); // @addr 0x00405664
procedure LStrCat3(var Dest: AnsiString; S1, S2: AnsiString); // @addr 0x0040570C
// Intrinsic UniqueStringA returns the writable string pointer. Native 405918
// is a JMP to the identified InternalUniqueString implementation (4058CC).
// ABI identity only: this declaration is not recovered RTL source/body proof.
function UniqueStringA(var Value: AnsiString): Pointer; // @addr $00405918
function LoadResString(ResStringRec: PResStringRec): AnsiString; // @addr $00407AE0
var
  HInstance: Longword; // @addr $008FD668
implementation
end.
