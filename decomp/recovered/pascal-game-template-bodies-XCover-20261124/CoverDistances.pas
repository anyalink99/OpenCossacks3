unit CoverDistances;

interface

type
  TCoverPair = class
  private
    First: Single;
    Second: Single;
    FirstSquared: Single;
    SecondSquared: Single;
  public
    procedure SetFirst(Value: Single);
    procedure SetSecond(Value: Single);
  end;

  TCoverLimits = class
  private
    Reserved04: array[0..235] of Byte;
    First: Single;
    FirstSquared: Single;
    ReservedF8: array[0..3] of Byte;
    Second: Single;
    SecondSquared: Single;
  public
    procedure SetFirst(Value: Single);
    procedure SetSecond(Value: Single);
  end;

  TCoverManager = class
  private
    Reserved04: array[0..7] of Byte;
    DepthMax: Single;
    DepthMaxSquared: Single;
  public
    procedure SetDepthMax(Value: Single);
  end;

implementation

procedure TCoverPair.SetFirst(Value: Single);
begin
  First := Value;
  FirstSquared := Sqr(First);
end;

procedure TCoverPair.SetSecond(Value: Single);
begin
  Second := Value;
  SecondSquared := Sqr(Second);
end;

procedure TCoverLimits.SetFirst(Value: Single);
begin
  First := Value;
  FirstSquared := Sqr(First);
end;

procedure TCoverLimits.SetSecond(Value: Single);
begin
  Second := Value;
  SecondSquared := Sqr(Second);
end;

procedure TCoverManager.SetDepthMax(Value: Single);
begin
  DepthMax := Value;
  DepthMaxSquared := Sqr(DepthMax);
end;

end.
