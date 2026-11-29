//sym TXDMScript.LoadSerialTypeClassFromStruct
unit GB0070BFE8_P11;
{ XDMScript: TXDMScript.LoadSerialTypeClassFromStruct adds one member to a script class
  for each child of a parser struct (member name = type name), reporting through the
  debug log every member whose type is unknown, already exists or cannot be created,
  and compiles the class when all members are in place.
  The DS classes are declared with their virtual methods in VMT order, each named
  after the implementation the class's VMT holds. }
interface
uses Types;
type
  TDSObjectFlags = set of 0..23;
  TDSMemberFlags = set of 0..23;
  TDSBaseObject = class(TObject)
  public
    F4: array[$4..$F] of Byte;
    FFlags: TDSObjectFlags;
    F14: array[$14..$17] of Byte;
    procedure dep_0051FCE0; virtual;
    procedure dep_0051FBBC; virtual;
    procedure dep_0051FBD0; virtual;
    procedure dep_0051FBD4; virtual;
    procedure dep_0051FA14; virtual;
    procedure dep_0051FB6C; virtual;
    procedure dep_0051FB98; virtual;
    procedure dep_0051FB9C; virtual;
    procedure dep_0051FBA8; virtual;   { compile: includes flag 2 }
    procedure dep_0051FBF0; virtual;
    function dep_0051FCB0(const Name: string): TDSBaseObject;   { find type }
    function dep_0051FCC8(const Name: string): TDSBaseObject;   { find member }
  end;
  TDSTypeBase = class(TDSBaseObject)
  public
    F18: array[$18..$33] of Byte;
    procedure dep_00520010; virtual;
  end;
  TDSLabel = class(TDSTypeBase)
  end;
  TDSFunction = class(TDSLabel)
  public
    function dep_00520F9C(const Name: string; Flags: TDSMemberFlags; AType: TDSBaseObject;
      Data: Integer; Pos: TPoint): TDSBaseObject; virtual;   { add member }
  end;
  TDSTypeCompileBase = class(TDSFunction)
  end;
  TDSTypeClass = class(TDSTypeCompileBase)
  end;
  TDSUnit = class(TDSTypeBase)
  public
    F34: array[$34..$37] of Byte;
  end;
  TDSManager = class(TDSUnit)
  public
    F38: array[$38..$4B] of Byte;
  end;
  TOSWParserStruct = class(TObject)
  public
    F4: array[$4..$F] of Byte;
    FValue: string;
    FName: string;
    function dep_008959B0: Integer;
    function dep_00895D5C(Index: Integer): TOSWParserStruct;
    property Count: Integer read dep_008959B0;
    property Items[Index: Integer]: TOSWParserStruct read dep_00895D5C; default;
  end;
  TXDMScript = class(TDSManager)
  public
    F4C: array[$4C..$B3] of Byte;
    FSerialTypes: TDSUnit;
    procedure LoadSerialTypeClassFromStruct(AClass: TDSTypeClass; Struct: TOSWParserStruct);
  end;
function dep_0051F588(const Name: string): TDSBaseObject;     { built-in type by name }
function dep_00518340(const S: string): string;
function dep_00407E5C(AX, AY: Integer): TPoint;              { Types.Point }
function dep_008CECB0(const Msg: string): string;            { debug log }
implementation
procedure TDSBaseObject.dep_0051FCE0; begin end;
procedure TDSBaseObject.dep_0051FBBC; begin end;
procedure TDSBaseObject.dep_0051FBD0; begin end;
procedure TDSBaseObject.dep_0051FBD4; begin end;
procedure TDSBaseObject.dep_0051FA14; begin end;
procedure TDSBaseObject.dep_0051FB6C; begin end;
procedure TDSBaseObject.dep_0051FB98; begin end;
procedure TDSBaseObject.dep_0051FB9C; begin end;
procedure TDSBaseObject.dep_0051FBA8; begin end;
procedure TDSBaseObject.dep_0051FBF0; begin end;
function TDSBaseObject.dep_0051FCB0(const Name: string): TDSBaseObject; begin Result := nil; end;
function TDSBaseObject.dep_0051FCC8(const Name: string): TDSBaseObject; begin Result := nil; end;
procedure TDSTypeBase.dep_00520010; begin end;
function TDSFunction.dep_00520F9C(const Name: string; Flags: TDSMemberFlags; AType: TDSBaseObject;
  Data: Integer; Pos: TPoint): TDSBaseObject; begin Result := nil; end;
function TOSWParserStruct.dep_008959B0: Integer; begin Result := 0; end;
function TOSWParserStruct.dep_00895D5C(Index: Integer): TOSWParserStruct; begin Result := nil; end;
function dep_0051F588(const Name: string): TDSBaseObject; begin Result := nil; end;
function dep_00518340(const S: string): string; begin end;
function dep_00407E5C(AX, AY: Integer): TPoint; begin end;
function dep_008CECB0(const Msg: string): string; begin end;
procedure TXDMScript.LoadSerialTypeClassFromStruct(AClass: TDSTypeClass; Struct: TOSWParserStruct);
var
  Success: Boolean;
  I: Integer;
  MemberType, Member: TDSBaseObject;
begin
  Success := Struct.Count > 0;
  for I := 0 to Struct.Count - 1 do
  begin
    MemberType := dep_0051F588(Struct[I].FValue);
    if MemberType = nil then
      MemberType := FSerialTypes.dep_0051FCB0(dep_00518340(Struct[I].FValue));
    if MemberType <> nil then
    begin
      if not (2 in MemberType.FFlags) then
        Success := False;
      if AClass.dep_0051FCC8(Struct[I].FName) = nil then
      begin
        Member := AClass.dep_00520F9C(Struct[I].FName, [7, 12], MemberType, 0, dep_00407E5C(0, 0));
        if Member = nil then
        begin
          dep_008CECB0('LoadSerialTypeClassFromStruct() - failed to create member of class: ' +
            Struct.FName + '::' + Struct[I].FName + '=' + Struct[I].FValue);
          Success := False;
        end;
      end
      else
      begin
        dep_008CECB0('LoadSerialTypeClassFromStruct() - already existed member of class: ' +
          Struct.FName + '::' + Struct[I].FName + '=' + Struct[I].FValue);
        Success := False;
      end;
    end
    else
    begin
      dep_008CECB0('LoadSerialTypeClassFromStruct() - failed to create member of class: ' +
        Struct.FName + '::' + Struct[I].FName + '=' + Struct[I].FValue);
      Success := False;
    end;
  end;
  if Success then
    AClass.dep_0051FBA8;
end;
end.
