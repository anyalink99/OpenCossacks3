{$R-,T-,X+,H+,B-}
unit GB00425784_IDX1;
interface
uses Windows, SysUtils, Types, RTLConsts, TypInfo, Classes;
type
  TPersistent = class(TObject)
  private
    procedure AssignError(Source: TPersistent);
  protected
    procedure AssignTo(Dest: TPersistent); virtual;
    procedure DefineProperties(Filer: TFiler); virtual;
    function  GetOwner: TPersistent; dynamic;
  public
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); virtual;
    function  GetNamePath: string; dynamic;
  end;
procedure dep_00428448(Instance: TPersistent);
implementation
procedure dep_00428448(Instance: TPersistent);
begin
end;

destructor TPersistent.Destroy;
begin
  dep_00428448(Self);
  inherited Destroy;
end;
procedure TPersistent.Assign(Source: TPersistent);
begin
  if Source <> nil then Source.AssignTo(Self) else AssignError(nil);
end;
procedure TPersistent.AssignError(Source: TPersistent);
var
  SourceName: string;
begin
  if Source <> nil then
    SourceName := Source.ClassName else
    SourceName := 'nil';
  raise EConvertError.CreateResFmt(@SAssignError, [SourceName, ClassName]);
end;
procedure TPersistent.AssignTo(Dest: TPersistent);
begin
  Dest.AssignError(Self);
end;
procedure TPersistent.DefineProperties(Filer: TFiler);
begin
end;
function TPersistent.GetNamePath: string;
var
  S: string;
begin
  Result := ClassName;
  if (GetOwner <> nil) then
  begin
    S := GetOwner.GetNamePath;
    if S <> '' then
      Result := S + '.' + Result;
  end;
end;
function TPersistent.GetOwner: TPersistent;
begin
  Result := nil;
end;
end.
