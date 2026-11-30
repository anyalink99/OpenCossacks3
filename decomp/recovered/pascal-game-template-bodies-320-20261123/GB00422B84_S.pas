{$R-,T-,X+,H+,B-}
unit GB00422B84_S;
interface
type
  TStream = class(TObject)
  public
    function Read(var Buffer; Count: Longint): Longint; virtual; abstract;
    function Write(const Buffer; Count: Longint): Longint; virtual; abstract;
  end;
implementation
end.
