unit GB008D7278_V2b;
interface
uses SysUtils, Classes;
type
  { Classes.EStringListError (native VMT self-pointer cell 004221DC) }
  TC004221DC = class(Exception);

  TWideStrings = class(TPersistent)
  public
    procedure Error(const Msg: WideString; Data: Integer); overload;
  end;
implementation
procedure TWideStrings.Error(const Msg: WideString; Data: Integer);

  function ReturnAddr: Pointer;
  asm
          MOV     EAX,[EBP+4]
  end;

begin
  raise TC004221DC.CreateFmt(Msg, [Data]) at ReturnAddr;
end;
end.
