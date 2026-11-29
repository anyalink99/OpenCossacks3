unit GB0074155C_P3;

interface

type
  TFlagSet = set of 0..15;

  TFlagHolder = class(TObject)
  private
    FTag: Integer;
    FFlags: TFlagSet;
  public
    procedure ClearFlag(Index: Byte);
  end;

implementation

procedure TFlagHolder.ClearFlag(Index: Byte);
begin
  Exclude(FFlags, Index);
end;

end.
