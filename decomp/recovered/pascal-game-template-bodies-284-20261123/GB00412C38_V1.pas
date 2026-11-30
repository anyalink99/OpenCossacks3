{$H+}
unit GB00412C38_V1;
interface
type
  UINT = LongWord;
  HMODULE = LongWord;
function dep_004083F4(uMode: UINT): UINT; stdcall;
function dep_0040836C(lpLibFileName: PChar): HMODULE; stdcall;
function SafeLoadLibrary(const Filename: string; ErrorMode: UINT): HMODULE;
implementation
function dep_004083F4(uMode: UINT): UINT; stdcall;
begin
  Result := 0;
end;
function dep_0040836C(lpLibFileName: PChar): HMODULE; stdcall;
begin
  Result := 0;
end;

function SafeLoadLibrary(const Filename: string; ErrorMode: UINT): HMODULE;
var
  OldMode: UINT;
  FPUControlWord: Word;
begin
  OldMode := dep_004083F4(ErrorMode);
  try
    asm
      FNSTCW  FPUControlWord
    end;
    try
      Result := dep_0040836C(PChar(Filename));
    finally
      asm
        FNCLEX
        FLDCW FPUControlWord
      end;
    end;
  finally
    dep_004083F4(OldMode);
  end;
end;
end.
