unit GB00606EB0_P3;

interface

uses SysUtils, GC00606EB0;

type
  EOleError = class(Exception);

  PDispIDList = ^TDispIDList;
  TDispIDList = array[0..65535] of Integer;

const
  DISP_E_UNKNOWNNAME = HResult($80020006);

function dep_0040D690(const Str: PChar): Cardinal;                     { SysUtils.StrLen }
function dep_0040839C(CodePage, dwFlags: Cardinal; lpMultiByteStr: PChar;
  cchMultiByte: Integer; lpWideCharStr: PWideChar; cchWideChar: Integer): Integer; stdcall;
                                                                        { Windows.MultiByteToWideChar }
function dep_004082E4: Cardinal; stdcall;                               { Windows.GetThreadLocale }
procedure dep_00606684(Result: HResult);                                { OleCheck }
procedure GetIDsOfNames(const Dispatch: IDispatch; Names: PChar;
  NameCount: Integer; DispIDs: PDispIDList);

implementation

resourcestring
  SNoMethod = 'Method ''%s'' not supported by automation object';

function dep_0040D690(const Str: PChar): Cardinal;
begin
  Result := 0;
end;

function dep_0040839C(CodePage, dwFlags: Cardinal; lpMultiByteStr: PChar;
  cchMultiByte: Integer; lpWideCharStr: PWideChar; cchWideChar: Integer): Integer; stdcall;
begin
  Result := 0;
end;

function dep_004082E4: Cardinal; stdcall;
begin
  Result := 0;
end;

procedure dep_00606684(Result: HResult);
begin
end;

{ ComObj.GetIDsOfNames (Delphi 7 RTL) }
procedure GetIDsOfNames(const Dispatch: IDispatch; Names: PChar;
  NameCount: Integer; DispIDs: PDispIDList);

  procedure dep_00606E7C; { RaiseNameException }
  begin
    raise EOleError.CreateResFmt(@SNoMethod, [Names]);
  end;

type
  PNamesArray = ^TNamesArray;
  TNamesArray = array[0..0] of PWideChar;
var
  N, SrcLen, DestLen: Integer;
  Src: PChar;
  Dest: PWideChar;
  NameRefs: PNamesArray;
  StackTop: Pointer;
  Temp: Integer;
begin
  Src := Names;
  N := 0;
  asm
    MOV  StackTop, ESP
    MOV  EAX, NameCount
    INC  EAX
    SHL  EAX, 2  // sizeof pointer = 4
    SUB  ESP, EAX
    LEA  EAX, NameRefs
    MOV  [EAX], ESP
  end;
  repeat
    SrcLen := dep_0040D690(Src);
    DestLen := dep_0040839C(0, 0, Src, SrcLen, nil, 0) + 1;
    asm
      MOV  EAX, DestLen
      ADD  EAX, EAX
      ADD  EAX, 3      // round up to 4 byte boundary
      AND  EAX, not 3
      SUB  ESP, EAX
      LEA  EAX, Dest
      MOV  [EAX], ESP
    end;
    if N = 0 then NameRefs[0] := Dest else NameRefs[NameCount - N] := Dest;
    dep_0040839C(0, 0, Src, SrcLen, Dest, DestLen);
    Dest[DestLen-1] := #0;
    Inc(Src, SrcLen+1);
    Inc(N);
  until N = NameCount;
  Temp := Dispatch.GetIDsOfNames(dep_008F3180, NameRefs, NameCount,
    dep_004082E4, DispIDs);
  if Temp = Integer(DISP_E_UNKNOWNNAME) then dep_00606E7C else dep_00606684(Temp);
  asm
    MOV  ESP, StackTop
  end;
end;

end.
