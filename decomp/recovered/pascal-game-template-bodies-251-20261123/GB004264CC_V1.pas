{$R-,T-,X+,H+,B-}
unit GB004264CC_V1;
interface
uses SysUtils, RTLConsts, Classes;
type
  TStrings = class(TPersistent)
  protected
    procedure Error(const Msg: string; Data: Integer); overload;
    procedure Error(Msg: PResStringRec; Data: Integer); overload;
    function Get(Index: Integer): string; virtual; abstract;
  end;

  TStringList = class(TStrings)
  private
    FList: PStringItemList;
    FCount: Integer;
  protected
    function Get(Index: Integer): string; override;
  end;
implementation
procedure TStrings.Error(const Msg: string; Data: Integer);

  function ReturnAddr: Pointer;
  asm
          MOV     EAX,[EBP+4]
  end;

begin
  raise EStringListError.CreateFmt(Msg, [Data]) at ReturnAddr;
end;

procedure TStrings.Error(Msg: PResStringRec; Data: Integer);
begin
  Error(LoadResString(Msg), Data);
end;

function TStringList.Get(Index: Integer): string;
begin
  if (Index < 0) or (Index >= FCount) then Error(@SListIndexError, Index);
  Result := FList^[Index].FString;
end;
end.
