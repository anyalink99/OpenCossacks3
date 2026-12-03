unit dsBase;

{ dsBase.TDSBaseObject (VMT 0x51EC38, size 0x18): a named object of a compiled DScript program. }

interface

type
  TDSBaseObject = class(TObject)
  private
    FName: AnsiString;
    FOwner: TDSBaseObject;
    FTag: Integer;
    FFlags: Integer;
    FAddress: Pointer;
  public
    property Address: Pointer read FAddress;
  end;

implementation

end.
