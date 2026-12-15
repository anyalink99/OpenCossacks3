unit dsTypeString;

interface

uses dsBase;

type
  TDSTypeString = class(TDSTypeBase) // @size $34
  public
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $51E018 @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); // @addr $51EA88
  end;

procedure _StringDestroy(var Value: AnsiString); stdcall; // @addr $51DDC8
procedure _StringAdd(var Dest: AnsiString; const Source: AnsiString); stdcall; // @addr $51DDD8
procedure _StringSet(var Dest: AnsiString; const Source: AnsiString); stdcall; // @addr $51DDF0
function _StringCmpEq(const Left, Right: AnsiString): Boolean; stdcall; // @addr $51DE04
function _StringCmpNotEq(const Left, Right: AnsiString): Boolean; stdcall; // @addr $51DE1C
function _StringCmpLess(const Left, Right: AnsiString): Boolean; stdcall; // @addr $51DE34
function _StringCmpLessEq(const Left, Right: AnsiString): Boolean; stdcall; // @addr $51DE4C
function _StringCmpMore(const Left, Right: AnsiString): Boolean; stdcall; // @addr $51DE64
function _StringCmpMoreEq(const Left, Right: AnsiString): Boolean; stdcall; // @addr $51DE7C
function _StringToInt(const Value: AnsiString): Integer; stdcall; // @addr $51DE94
function _StringToBool(const Value: AnsiString): Boolean; stdcall; // @addr $51DEA8
function _StringToFloat(const Value: AnsiString): Single; stdcall; // @addr $51DEBC
procedure _StringFromInt(var Dest: AnsiString; Value: Integer); stdcall; // @addr $51DEDC
procedure _StringFromBool(var Dest: AnsiString; Value: Boolean); stdcall; // @addr $51DF28
procedure _StringFromFloat(var Dest: AnsiString; Value: Single); stdcall; // @addr $51DF78
function _StringArray(const Value: AnsiString; Index: Integer): Char; stdcall; // @addr $51DFCC
function _StringLength(const Value: AnsiString): Integer; stdcall; // @addr $51DFF4
function _StringPos(const Value, Substring: AnsiString): Integer; stdcall; // @addr $51E004

implementation

uses SysUtils, Types;

{ @routine $51DDC8 _StringDestroy }
procedure _StringDestroy(var Value: AnsiString); stdcall;
begin
  Value := '';
end;
{ @end $51DDC8 }

{ @routine $51DDD8 _StringAdd }
procedure _StringAdd(var Dest: AnsiString; const Source: AnsiString); stdcall;
begin
  Dest := Dest + Source;
end;
{ @end $51DDD8 }

{ @routine $51DDF0 _StringSet }
procedure _StringSet(var Dest: AnsiString; const Source: AnsiString); stdcall;
begin
  Dest := Source;
end;
{ @end $51DDF0 }

{ @routine $51DE04 _StringCmpEq }
function _StringCmpEq(const Left, Right: AnsiString): Boolean; stdcall;
begin
  Result := Left = Right;
end;
{ @end $51DE04 }

{ @routine $51DE1C _StringCmpNotEq }
function _StringCmpNotEq(const Left, Right: AnsiString): Boolean; stdcall;
begin
  Result := Left <> Right;
end;
{ @end $51DE1C }

{ @routine $51DE34 _StringCmpLess }
function _StringCmpLess(const Left, Right: AnsiString): Boolean; stdcall;
begin
  Result := Left < Right;
end;
{ @end $51DE34 }

{ @routine $51DE4C _StringCmpLessEq }
function _StringCmpLessEq(const Left, Right: AnsiString): Boolean; stdcall;
begin
  Result := Left <= Right;
end;
{ @end $51DE4C }

{ @routine $51DE64 _StringCmpMore }
function _StringCmpMore(const Left, Right: AnsiString): Boolean; stdcall;
begin
  Result := Left > Right;
end;
{ @end $51DE64 }

{ @routine $51DE7C _StringCmpMoreEq }
function _StringCmpMoreEq(const Left, Right: AnsiString): Boolean; stdcall;
begin
  Result := Left >= Right;
end;
{ @end $51DE7C }

{ @routine $51DE94 _StringToInt }
function _StringToInt(const Value: AnsiString): Integer; stdcall;
begin
  Result := StrToIntDef(Value, 0);
end;
{ @end $51DE94 }

{ @routine $51DEA8 _StringToBool }
function _StringToBool(const Value: AnsiString): Boolean; stdcall;
begin
  Result := StrToBoolDef(Value, False);
end;
{ @end $51DEA8 }

{ @routine $51DEBC _StringToFloat }
function _StringToFloat(const Value: AnsiString): Single; stdcall;
begin
  Result := StrToFloatDef(Value, 0);
end;
{ @end $51DEBC }

{ @routine $51DEDC _StringFromInt }
procedure _StringFromInt(var Dest: AnsiString; Value: Integer); stdcall;
begin
  Dest := IntToStr(Value);
end;
{ @end $51DEDC }

{ @routine $51DF28 _StringFromBool }
procedure _StringFromBool(var Dest: AnsiString; Value: Boolean); stdcall;
begin
  Dest := BoolToStr(Value, False);
end;
{ @end $51DF28 }

{ @routine $51DF78 _StringFromFloat }
procedure _StringFromFloat(var Dest: AnsiString; Value: Single); stdcall;
begin
  Dest := FloatToStr(Value);
end;
{ @end $51DF78 }

{ @routine $51DFCC _StringArray }
function _StringArray(const Value: AnsiString; Index: Integer): Char; stdcall;
begin
  if (Index > 0) and (Index < Length(Value)) then
    Result := Value[Index]
  else
    Result := #0;
end;
{ @end $51DFCC }

{ @routine $51DFF4 _StringLength }
function _StringLength(const Value: AnsiString): Integer; stdcall;
begin
  Result := Length(Value);
end;
{ @end $51DFF4 }

{ @routine $51E004 _StringPos }
function _StringPos(const Value, Substring: AnsiString): Integer; stdcall;
begin
  Result := Pos(Substring, Value);
end;
{ @end $51E004 }

{ @routine $51E018 TDSTypeString_Create }
constructor TDSTypeString.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
const
  SelfArgument = 'self';
var
  OperatorFunction: TDSFunction;
begin
  StorageSize := {$IFDEF CPUX86_64}SizeOf(Pointer){$ELSE}4{$ENDIF};
  Signed := False;
  TypeKind := dstcString;
  inherited Create(AName, AFlags, AParent);

  OperatorFunction := TDSFunction.CreateInitialize(Name, [dsoConst, dsoClassMember], Self, nil,
    TDSAddress(@_StringDestroy), dsfmDestructor);
  AddSpecial(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoReference], Self, 0, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('add', [dsoConst, dsoClassMember], Self, nil,
    TDSAddress(@_StringAdd), dsfmProcedure);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoReference], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 1, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('+', [dsoConst, dsoClassMember], Self, nil,
    TDSAddress(@_StringAdd), dsfmProcedure);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoReference], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 1, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('set', [dsoConst, dsoClassMember], Self, nil,
    TDSAddress(@_StringSet), dsfmProcedure);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoReference], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 1, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize(':=', [dsoConst, dsoClassMember], Self, nil,
    TDSAddress(@_StringSet), dsfmProcedure);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoReference], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 1, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('=', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeBool,
    TDSAddress(@_StringCmpEq), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 1, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('<>', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeBool,
    TDSAddress(@_StringCmpNotEq), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 1, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('<', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeBool,
    TDSAddress(@_StringCmpLess), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 1, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('<=', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeBool,
    TDSAddress(@_StringCmpLessEq), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 1, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('>', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeBool,
    TDSAddress(@_StringCmpMore), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 1, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('>=', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeBool,
    TDSAddress(@_StringCmpMoreEq), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 1, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('ToInt', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeInteger,
    TDSAddress(@_StringToInt), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('ToBool', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeBool,
    TDSAddress(@_StringToBool), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('ToFloat', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeFloat,
    TDSAddress(@_StringToFloat), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('FromInt', [dsoConst, dsoClassMember], Self, nil,
    TDSAddress(@_StringFromInt), dsfmProcedure);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoReference], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('value', [dsoConst], BuiltInOrignTypeInteger, 0, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('FromBool', [dsoConst, dsoClassMember], Self, nil,
    TDSAddress(@_StringFromBool), dsfmProcedure);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoReference], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('value', [dsoConst], BuiltInOrignTypeBool, 0, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('FromFloat', [dsoConst, dsoClassMember], Self, nil,
    TDSAddress(@_StringFromFloat), dsfmProcedure);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoReference], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('value', [dsoConst], BuiltInOrignTypeFloat, 0, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('[]', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeChar,
    TDSAddress(@_StringArray), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('ind', [dsoConst], BuiltInOrignTypeInteger, 0, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('length', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeInteger,
    TDSAddress(@_StringLength), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));

  OperatorFunction := TDSFunction.CreateInitialize('pos', [dsoConst, dsoClassMember], Self, BuiltInOrignTypeInteger,
    TDSAddress(@_StringPos), dsfmFunction);
  AddFunction(OperatorFunction);
  OperatorFunction.CreateVariable(SelfArgument, [dsoConst], Self, 0, Point(0, 0));
  OperatorFunction.CreateVariable('source', [dsoConst], Self, 0, Point(0, 0));
end;
{ @end $51E018 }

{ @routine $51EA88 TDSTypeString_CreateInitialize }
constructor TDSTypeString.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  inherited CreateInitialize(AName, AFlags, AParent, {$IFDEF CPUX86_64}SizeOf(Pointer){$ELSE}4{$ENDIF}, False, dstcString, nil);
end;
{ @end $51EA88 }

// @unit-initialization $51EB04
// @unit-finalization $51EAD4
initialization
finalization
end.
