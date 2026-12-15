unit OSWConversions;

interface

type
  TOSWDataConvertor_Base = class(TObject) // @size $04
  public
    class function ToString(const Data; out Text: AnsiString): Boolean; virtual; // @addr $89BB40 @slot $00
    class function ToData(const Text: AnsiString; out Data): Boolean; virtual; // @addr $89BB48 @slot $04
  end;

  TOSWDC_String = class(TOSWDataConvertor_Base) // @size $04
  public
    class function ToString(const Data; out Text: AnsiString): Boolean; override; // @addr $89BB60 @slot $00
    class function ToData(const Text: AnsiString; out Data): Boolean; override; // @addr $89BB4C @slot $04
  end;

  TOSWDC_Integer = class(TOSWDataConvertor_Base) // @size $04
  public
    class function ToString(const Data; out Text: AnsiString): Boolean; override; // @addr $89BBC4 @slot $00
    class function ToData(const Text: AnsiString; out Data): Boolean; override; // @addr $89BB80 @slot $04
  end;

  TOSWDC_Word = class(TOSWDataConvertor_Base) // @size $04
  public
    class function ToString(const Data; out Text: AnsiString): Boolean; override; // @addr $89BED0 @slot $00
    class function ToData(const Text: AnsiString; out Data): Boolean; override; // @addr $89BE88 @slot $04
  end;

  TOSWDC_LongWord = class(TOSWDataConvertor_Base) // @size $04
  public
    class function ToString(const Data; out Text: AnsiString): Boolean; override; // @addr $89BF80 @slot $00
    class function ToData(const Text: AnsiString; out Data): Boolean; override; // @addr $89BF3C @slot $04
  end;

  TOSWDC_Single = class(TOSWDataConvertor_Base) // @size $04
  public
    class function ToString(const Data; out Text: AnsiString): Boolean; override; // @addr $89BC4C @slot $00
    class function ToData(const Text: AnsiString; out Data): Boolean; override; // @addr $89BC2C @slot $04
  end;

  TOSWDC_Double = class(TOSWDataConvertor_Base) // @size $04
  public
    class function ToString(const Data; out Text: AnsiString): Boolean; override; // @addr $89BE18 @slot $00
    class function ToData(const Text: AnsiString; out Data): Boolean; override; // @addr $89BDF8 @slot $04
  end;

  TOSWDC_Boolean = class(TOSWDataConvertor_Base) // @size $04
  public
    class function ToString(const Data; out Text: AnsiString): Boolean; override; // @addr $89BD4C @slot $00
    class function ToData(const Text: AnsiString; out Data): Boolean; override; // @addr $89BCBC @slot $04
  end;

  TOSWDC_Byte = class(TOSWDataConvertor_Base) // @size $04
  public
    class function ToString(const Data; out Text: AnsiString): Boolean; override; // @addr $89BDC4 @slot $00
    class function ToData(const Text: AnsiString; out Data): Boolean; override; // @addr $89BDA8 @slot $04
  end;

  TOSWDataConvertorClass = class of TOSWDataConvertor_Base;

implementation

uses OSWUtils, SysUtils;

{ @routine $89BB40 TOSWDataConvertor_Base_ToString }
class function TOSWDataConvertor_Base.ToString(const Data; out Text: AnsiString): Boolean;
begin
  Result := True;
end;
{ @end $89BB40 }

{ @routine $89BB48 TOSWDataConvertor_Base_ToData }
class function TOSWDataConvertor_Base.ToData(const Text: AnsiString; out Data): Boolean;
begin
  Result := True;
end;
{ @end $89BB48 }

{ @routine $89BB4C TOSWDC_String_ToData }
class function TOSWDC_String.ToData(const Text: AnsiString; out Data): Boolean;
begin
  AnsiString(Data) := Text;
  Result := True;
end;
{ @end $89BB4C }

{ @routine $89BB60 TOSWDC_String_ToString }
class function TOSWDC_String.ToString(const Data; out Text: AnsiString): Boolean;
begin
  Text := AnsiString(Data);
  Result := True;
end;
{ @end $89BB60 }

{ @routine $89BB80 TOSWDC_Integer_ToData }
class function TOSWDC_Integer.ToData(const Text: AnsiString; out Data): Boolean;
var
  Parsed: Integer;
begin
  if Text = '0' then
  begin
    Result := True;
    Integer(Data) := 0;
  end
  else
  begin
    Parsed := StrToIntDef(Text, 0);
    Result := Parsed <> 0;
    if Result then Integer(Data) := Parsed;
  end;
end;
{ @end $89BB80 }

{ @routine $89BBC4 TOSWDC_Integer_ToString }
class function TOSWDC_Integer.ToString(const Data; out Text: AnsiString): Boolean;
begin
  Result := True;
  Text := IntToStr(Integer(Data));
end;
{ @end $89BBC4 }

{ @routine $89BC2C TOSWDC_Single_ToData }
class function TOSWDC_Single.ToData(const Text: AnsiString; out Data): Boolean;
begin
  Result := True;
  Single(Data) := OSWUtils.StrToFloatDef(Text, 0);
end;
{ @end $89BC2C }

{ @routine $89BC4C TOSWDC_Single_ToString }
class function TOSWDC_Single.ToString(const Data; out Text: AnsiString): Boolean;
begin
  Result := True;
  Text := FloatToStrDot(Single(Data));
end;
{ @end $89BC4C }

{ @routine $89BCBC TOSWDC_Boolean_ToData }
class function TOSWDC_Boolean.ToData(const Text: AnsiString; out Data): Boolean;
begin
  Result := True;
  if (Text = '0') or SameText(Text, 'false') then Boolean(Data) := False
  else if (Text = '1') or SameText(Text, 'true') then Boolean(Data) := True
  else Result := False;
end;
{ @end $89BCBC }

{ @routine $89BD4C TOSWDC_Boolean_ToString }
class function TOSWDC_Boolean.ToString(const Data; out Text: AnsiString): Boolean;
begin
  Result := True;
  if Boolean(Data) then Text := 'True' else Text := 'False';
end;
{ @end $89BD4C }

{ @routine $89BDA8 TOSWDC_Byte_ToData }
class function TOSWDC_Byte.ToData(const Text: AnsiString; out Data): Boolean;
var
  I: Integer;
begin
  Result := TOSWDC_Integer.ToData(Text, I);
  if Result then Byte(Data) := I;
end;
{ @end $89BDA8 }

{ @routine $89BDC4 TOSWDC_Byte_ToString }
class function TOSWDC_Byte.ToString(const Data; out Text: AnsiString): Boolean;
var
  I: Integer;
begin
  I := Byte(Data);
  Result := TOSWDC_Integer.ToString(I, Text);
end;
{ @end $89BDC4 }

{ @routine $89BDF8 TOSWDC_Double_ToData }
class function TOSWDC_Double.ToData(const Text: AnsiString; out Data): Boolean;
begin
  Result := True;
  Double(Data) := OSWUtils.StrToFloatDef(Text, 0);
end;
{ @end $89BDF8 }

{ @routine $89BE18 TOSWDC_Double_ToString }
class function TOSWDC_Double.ToString(const Data; out Text: AnsiString): Boolean;
begin
  Result := True;
  Text := FloatToStrDot(Double(Data));
end;
{ @end $89BE18 }

{ @routine $89BE88 TOSWDC_Word_ToData }
class function TOSWDC_Word.ToData(const Text: AnsiString; out Data): Boolean;
var
  Parsed: Word;
begin
  if Text = '0' then
  begin
    Result := True;
    Word(Data) := 0;
  end
  else
  begin
    Parsed := StrToIntDef(Text, 0);
    Result := Parsed <> 0;
    if Result then Word(Data) := Parsed;
  end;
end;
{ @end $89BE88 }

{ @routine $89BED0 TOSWDC_Word_ToString }
class function TOSWDC_Word.ToString(const Data; out Text: AnsiString): Boolean;
begin
  Result := True;
  Text := IntToStr(Word(Data));
end;
{ @end $89BED0 }

{ @routine $89BF3C TOSWDC_LongWord_ToData }
class function TOSWDC_LongWord.ToData(const Text: AnsiString; out Data): Boolean;
var
  Parsed: LongWord;
begin
  if Text = '0' then
  begin
    Result := True;
    LongWord(Data) := 0;
  end
  else
  begin
    Parsed := StrToIntDef(Text, 0);
    Result := Parsed <> 0;
    if Result then LongWord(Data) := Parsed;
  end;
end;
{ @end $89BF3C }

{ @routine $89BF80 TOSWDC_LongWord_ToString }
class function TOSWDC_LongWord.ToString(const Data; out Text: AnsiString): Boolean;
begin
  Result := True;
  Text := SysUtils.IntToStr(LongWord(Data));
end;
{ @end $89BF80 }

// @unit-initialization $89C01C
// @unit-finalization $89BFEC
initialization
finalization
end.
