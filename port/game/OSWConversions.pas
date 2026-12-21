unit OSWConversions;
{$I oc3.inc}

{ Text codecs of the native unit OSWConversions (0x0089BB40..0x0089C01C): class-function convertors used by the
  OSWSerializer parser structures to read and write typed values as text. VMT slot 0 = Encode, slot 1 = Decode
  (called through TOSWConvertorClass). Translated from this repository's decomp/ recovery and the game binary. }

interface

type
  TOSWDataConvertor_Base = class(TObject)
  public
    class function Encode(const Input; out Text: AnsiString): Boolean; virtual;  { 0x0089BB40 }
    class function Decode(const Text: AnsiString; var Output): Boolean; virtual; { 0x0089BB48 }
  end;

  TOSWConvertorClass = class of TOSWDataConvertor_Base;

  TOSWDC_String = class(TOSWDataConvertor_Base)
  public
    class function Encode(const Input; out Text: AnsiString): Boolean; override;
    class function Decode(const Text: AnsiString; var Output): Boolean; override;
  end;

  TOSWDC_Integer = class(TOSWDataConvertor_Base)
  public
    class function Encode(const Input; out Text: AnsiString): Boolean; override;
    class function Decode(const Text: AnsiString; var Output): Boolean; override;
  end;

  TOSWDC_Word = class(TOSWDataConvertor_Base)
  public
    class function Encode(const Input; out Text: AnsiString): Boolean; override;
    class function Decode(const Text: AnsiString; var Output): Boolean; override;
  end;

  TOSWDC_LongWord = class(TOSWDataConvertor_Base)
  public
    class function Encode(const Input; out Text: AnsiString): Boolean; override;
    class function Decode(const Text: AnsiString; var Output): Boolean; override;
  end;

  TOSWDC_Single = class(TOSWDataConvertor_Base)
  public
    class function Encode(const Input; out Text: AnsiString): Boolean; override;
    class function Decode(const Text: AnsiString; var Output): Boolean; override;
  end;

  TOSWDC_Double = class(TOSWDataConvertor_Base)
  public
    class function Encode(const Input; out Text: AnsiString): Boolean; override;
    class function Decode(const Text: AnsiString; var Output): Boolean; override;
  end;

  TOSWDC_Boolean = class(TOSWDataConvertor_Base)
  public
    class function Encode(const Input; out Text: AnsiString): Boolean; override;
    class function Decode(const Text: AnsiString; var Output): Boolean; override;
  end;

  TOSWDC_Byte = class(TOSWDataConvertor_Base)
  public
    class function Encode(const Input; out Text: AnsiString): Boolean; override;
    class function Decode(const Text: AnsiString; var Output): Boolean; override;
  end;

implementation

uses
  D7StrFloat, SysUtils, OSWUtils;

{ TOSWDataConvertor_Base }

{ $0089BB40 }
class function TOSWDataConvertor_Base.Encode(const Input; out Text: AnsiString): Boolean;
begin
  Result := True;
end;

{ $0089BB48 }
class function TOSWDataConvertor_Base.Decode(const Text: AnsiString; var Output): Boolean;
begin
  Result := True;
end;

{ TOSWDC_String }

{ $0089BB4C }
class function TOSWDC_String.Decode(const Text: AnsiString; var Output): Boolean;
begin
  AnsiString(Output) := Text;
  Result := True;
end;

{ $0089BB60 }
class function TOSWDC_String.Encode(const Input; out Text: AnsiString): Boolean;
begin
  Text := AnsiString(Input);
  Result := True;
end;

{ TOSWDC_Integer }

{ $0089BB80 }
class function TOSWDC_Integer.Decode(const Text: AnsiString; var Output): Boolean;
var
  Value: Integer;
begin
  if Text = '0' then
  begin
    Result := True;
    Integer(Output) := 0;
    Exit;
  end;
  Value := D7StrToIntDef(Text, 0);
  Result := Value <> 0;
  if Result then
    Integer(Output) := Value;
end;

{ $0089BBC4 }
class function TOSWDC_Integer.Encode(const Input; out Text: AnsiString): Boolean;
begin
  Result := True;
  Text := IntToStr(Integer(Input));
end;

{ TOSWDC_Single }

{ $0089BC2C }
class function TOSWDC_Single.Decode(const Text: AnsiString; var Output): Boolean;
begin
  Result := True;
  Single(Output) := Sub_0089A5D4(Text, 0);
end;

{ $0089BC4C }
class function TOSWDC_Single.Encode(const Input; out Text: AnsiString): Boolean;
begin
  Result := True;
  Text := Sub_0089A60C(Single(Input));
end;

{ TOSWDC_Boolean }

{ $0089BCBC }
class function TOSWDC_Boolean.Decode(const Text: AnsiString; var Output): Boolean;
begin
  Result := True;
  if (Text = '0') or SameText(Text, 'false') then
    Boolean(Output) := False
  else if (Text = '1') or SameText(Text, 'true') then
    Boolean(Output) := True
  else
    Result := False;
end;

{ $0089BD4C }
class function TOSWDC_Boolean.Encode(const Input; out Text: AnsiString): Boolean;
begin
  Result := True;
  if Boolean(Input) then
    Text := 'True'
  else
    Text := 'False';
end;

{ TOSWDC_Byte }

{ $0089BDA8 }
class function TOSWDC_Byte.Decode(const Text: AnsiString; var Output): Boolean;
var
  Value: Integer;
begin
  Result := TOSWDC_Integer.Decode(Text, Value);
  if Result then
    Byte(Output) := Value;
end;

{ $0089BDC4 }
class function TOSWDC_Byte.Encode(const Input; out Text: AnsiString): Boolean;
var
  Value: Integer;
begin
  Value := Byte(Input);
  Result := TOSWDC_Integer.Encode(Value, Text);
end;

{ TOSWDC_Double }

{ $0089BDF8 }
class function TOSWDC_Double.Decode(const Text: AnsiString; var Output): Boolean;
begin
  Result := True;
  Double(Output) := Sub_0089A5D4(Text, 0);
end;

{ $0089BE18 }
class function TOSWDC_Double.Encode(const Input; out Text: AnsiString): Boolean;
begin
  Result := True;
  Text := Sub_0089A60C(Double(Input));
end;

{ TOSWDC_Word }

{ $0089BE88 }
class function TOSWDC_Word.Decode(const Text: AnsiString; var Output): Boolean;
var
  Value: Word;
begin
  if Text = '0' then
  begin
    Result := True;
    Word(Output) := 0;
    Exit;
  end;
  Value := D7StrToIntDef(Text, 0);
  Result := Value <> 0;
  if Result then
    Word(Output) := Value;
end;

{ $0089BED0 }
class function TOSWDC_Word.Encode(const Input; out Text: AnsiString): Boolean;
begin
  Result := True;
  Text := IntToStr(Word(Input));
end;

{ TOSWDC_LongWord }

{ $0089BF3C: the carrier shown for this address belongs to another routine; written from the disassembly
  (same shape as TOSWDC_Integer.Decode with a 32-bit unsigned store). }
class function TOSWDC_LongWord.Decode(const Text: AnsiString; var Output): Boolean;
var
  Value: Integer;
begin
  if Text = '0' then
  begin
    Result := True;
    LongWord(Output) := 0;
    Exit;
  end;
  Value := D7StrToIntDef(Text, 0);
  Result := Value <> 0;
  if Result then
    LongWord(Output) := LongWord(Value);
end;

{ $0089BF80: IntToStr(Int64) with a zero high dword }
class function TOSWDC_LongWord.Encode(const Input; out Text: AnsiString): Boolean;
begin
  Result := True;
  Text := IntToStr(Int64(LongWord(Input)));
end;

end.
