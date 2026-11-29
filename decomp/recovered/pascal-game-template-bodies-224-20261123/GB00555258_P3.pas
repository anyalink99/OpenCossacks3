unit GB00555258_P3;

interface

type
  TException = class(TObject)
    constructor dep_00410DD4(const Msg: string);           { SysUtils.Exception.Create }
  end;
  TExceptionClass = class of TException;

  TWordArray = array[0..MaxInt div 2 - 1] of Word;
  PWordArray = ^TWordArray;
  TLongWordArray = array[0..MaxInt div 4 - 1] of LongWord;
  PLongWordArray = ^TLongWordArray;

var
  dep_0040AF14: TExceptionClass;                            { SysUtils.Exception }

function dep_0040C758(Value: Integer): string;              { SysUtils.IntToStr }
procedure ReverseByteOrder(Data: Pointer; ElemSize, Count: Integer);

implementation

constructor TException.dep_00410DD4(const Msg: string);
begin
end;

function dep_0040C758(Value: Integer): string;
begin
  Result := '';
end;

{ Convert Count big-endian elements of ElemSize bytes (LightWave files) in place. }
procedure ReverseByteOrder(Data: Pointer; ElemSize, Count: Integer);
var
  W: Word;
  L: LongWord;
  I: Integer;
begin
  I := 0;
  case ElemSize of
    2:
      while I < Count do
      begin
        W := PWordArray(Data)^[I];
        asm
          MOV   AX, W
          XCHG  AL, AH
          MOV   W, AX
        end;
        PWordArray(Data)^[I] := W;
        Inc(I);
      end;
    4:
      while I < Count do
      begin
        L := PLongWordArray(Data)^[I];
        asm
          MOV   EAX, L
          BSWAP EAX
          MOV   L, EAX
        end;
        PLongWordArray(Data)^[I] := L;
        Inc(I);
      end;
  else
    raise dep_0040AF14.dep_00410DD4('Lightwave.ReverseByteOrder: Invalid Size = ' + dep_0040C758(ElemSize));
  end;
end;

end.
