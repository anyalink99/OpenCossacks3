unit DSTypeString;
{$I oc3.inc}

{ The script string type (native 0x0051DD8C..0x0051EB0B): TDSTypeString registers the string operators and
  conversions of the script language, implemented by the stdcall handlers 0x0051DDC8..0x0051E004 (code of
  this unit placed after the VMT; the inventory files them under the previous unit). Translated from the
  disassembly of the game binary; registration order, flags, kinds and parameter lists are the native ones. }

interface

uses
  dsBase;

type
  TDSTypeString = class(TDSTypeBase)
  public
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); override;  { 0x0051E018 }
    constructor Sub_0051EA88(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
  end;

implementation

uses
  D7StrFloat,
  SysUtils, Types, D7FloatStr;

const
  cFuncFlags: TDSFlags = [3, 11];                { 0x0051E938 }
  cVarParamFlags: TDSFlags = [4];                { 0x0051E93C }
  cParamFlags: TDSFlags = [3];                   { 0x0051E95C }

{ $0051DDC8: initializer }
procedure Sub_0051DDC8(var S: AnsiString); stdcall;
begin
  S := '';
end;

{ $0051DDD8: add, + }
procedure Sub_0051DDD8(var S: AnsiString; const Source: AnsiString); stdcall;
begin
  S := S + Source;
end;

{ $0051DDF0: set, := }
procedure Sub_0051DDF0(var S: AnsiString; const Source: AnsiString); stdcall;
begin
  S := Source;
end;

{ $0051DE04 }
function Sub_0051DE04(const S, Source: AnsiString): Boolean; stdcall;
begin
  Result := S = Source;
end;

{ $0051DE1C }
function Sub_0051DE1C(const S, Source: AnsiString): Boolean; stdcall;
begin
  Result := S <> Source;
end;

{ $0051DE34 }
function Sub_0051DE34(const S, Source: AnsiString): Boolean; stdcall;
begin
  Result := S < Source;
end;

{ $0051DE4C }
function Sub_0051DE4C(const S, Source: AnsiString): Boolean; stdcall;
begin
  Result := S <= Source;
end;

{ $0051DE64 }
function Sub_0051DE64(const S, Source: AnsiString): Boolean; stdcall;
begin
  Result := S > Source;
end;

{ $0051DE7C }
function Sub_0051DE7C(const S, Source: AnsiString): Boolean; stdcall;
begin
  Result := S >= Source;
end;

{ $0051DE94: ToInt }
function Sub_0051DE94(const S: AnsiString): Integer; stdcall;
begin
  Result := D7StrToIntDef(S, 0);
end;

{ $0051DEA8: ToBool }
function Sub_0051DEA8(const S: AnsiString): Boolean; stdcall;
begin
  Result := StrToBoolDef(S, False);
end;

{ $0051DEBC: ToFloat }
function Sub_0051DEBC(const S: AnsiString): Single; stdcall;
begin
  Result := D7StrToFloatDef(S, 0);
end;

{ $0051DEDC: FromInt }
procedure Sub_0051DEDC(var S: AnsiString; Value: Integer); stdcall;
begin
  S := IntToStr(Value);
end;

{ $0051DF28: FromBool }
procedure Sub_0051DF28(var S: AnsiString; Value: Boolean); stdcall;
begin
  S := BoolToStr(Value, False);
end;

{ $0051DF78: FromFloat }
procedure Sub_0051DF78(var S: AnsiString; Value: Single); stdcall;
begin
  S := D7FloatToStr(Value);
end;

{ $0051DFCC: [] (1-based; the last character is not reachable, as in the game) }
function Sub_0051DFCC(const S: AnsiString; Index: Integer): AnsiChar; stdcall;
begin
  if (Index > 0) and (Index < Length(S)) then
    Result := S[Index]
  else
    Result := #0;
end;

{ $0051DFF4: length }
function Sub_0051DFF4(const S: AnsiString): Integer; stdcall;
begin
  Result := Length(S);
end;

{ $0051E004: pos }
function Sub_0051E004(const S, Source: AnsiString): Integer; stdcall;
begin
  Result := Pos(Source, S);
end;

{ TDSTypeString }

constructor TDSTypeString.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
var
  F: TDSFunction;

  procedure Param(const AParamName: string; AParamFlags: TDSFlags; ADataType: TDSTypeBase; A: Integer);
  begin
    F.Sub_00520F9C(AParamName, AParamFlags, ADataType, A, Point(0, 0));
  end;

  procedure Func(const AFuncName: string; AResult: TDSTypeBase; AProc: Pointer; AKind: Byte);
  begin
    F := TDSFunction.Create(AFuncName, cFuncFlags, Self, AResult, AProc, AKind);
    Sub_005203B8(F);
  end;

begin
  FField30 := 4;
  FField2D := False;
  FKind := 4;
  inherited Create(AName, AFlags, AOwner);

  F := TDSFunction.Create(FName, cFuncFlags, Self, nil, @Sub_0051DDC8, 4);
  Sub_005203C4(F);
  Param('self', cVarParamFlags, Self, 0);

  Func('add', nil, @Sub_0051DDD8, 2);
  Param('self', cVarParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 1);
  Func('+', nil, @Sub_0051DDD8, 2);
  Param('self', cVarParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 1);
  Func('set', nil, @Sub_0051DDF0, 2);
  Param('self', cVarParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 1);
  Func(':=', nil, @Sub_0051DDF0, 2);
  Param('self', cVarParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 1);

  Func('=', Sub_0051F578, @Sub_0051DE04, 1);
  Param('self', cParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 1);
  Func('<>', Sub_0051F578, @Sub_0051DE1C, 1);
  Param('self', cParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 1);
  Func('<', Sub_0051F578, @Sub_0051DE34, 1);
  Param('self', cParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 1);
  Func('<=', Sub_0051F578, @Sub_0051DE4C, 1);
  Param('self', cParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 1);
  Func('>', Sub_0051F578, @Sub_0051DE64, 1);
  Param('self', cParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 1);
  Func('>=', Sub_0051F578, @Sub_0051DE7C, 1);
  Param('self', cParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 1);

  Func('ToInt', Sub_0051F560, @Sub_0051DE94, 1);
  Param('self', cParamFlags, Self, 0);
  Func('ToBool', Sub_0051F578, @Sub_0051DEA8, 1);
  Param('self', cParamFlags, Self, 0);
  Func('ToFloat', Sub_0051F580, @Sub_0051DEBC, 1);
  Param('self', cParamFlags, Self, 0);

  Func('FromInt', nil, @Sub_0051DEDC, 2);
  Param('self', cVarParamFlags, Self, 0);
  Param('value', cParamFlags, Sub_0051F560, 0);
  Func('FromBool', nil, @Sub_0051DF28, 2);
  Param('self', cVarParamFlags, Self, 0);
  Param('value', cParamFlags, Sub_0051F578, 0);
  Func('FromFloat', nil, @Sub_0051DF78, 2);
  Param('self', cVarParamFlags, Self, 0);
  Param('value', cParamFlags, Sub_0051F580, 0);

  Func('[]', Sub_0051F568, @Sub_0051DFCC, 1);
  Param('self', cParamFlags, Self, 0);
  Param('ind', cParamFlags, Sub_0051F560, 0);
  Func('length', Sub_0051F560, @Sub_0051DFF4, 1);
  Param('self', cParamFlags, Self, 0);
  Func('pos', Sub_0051F560, @Sub_0051E004, 1);
  Param('self', cParamFlags, Self, 0);
  Param('source', cParamFlags, Self, 0);
end;

constructor TDSTypeString.Sub_0051EA88(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  inherited Sub_0051FF3C(AName, AFlags, AOwner, 4, 0, 4, 0);
end;

end.
