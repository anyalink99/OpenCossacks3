program AncillaryProbe;

{$APPTYPE CONSOLE}
{$M+}

uses Classes;

type
  TProbeOwner = class(TComponent)
  published
    ProbeChild: TComponent;
  end;

  TProbeComponent = class(TObject)
  private
    FText: AnsiString;
    FWide: WideString;
  public
    procedure Update; dynamic;
  published
    procedure Execute;
  end;

procedure TProbeComponent.Update;
begin
  FText := 'dynamic';
end;

procedure TProbeComponent.Execute;
begin
  FWide := 'published';
end;

var
  Item: TProbeComponent;
begin
  Writeln(TProbeOwner.ClassName);
  Item := TProbeComponent.Create;
  try
    Item.Update;
    Item.Execute;
    Writeln(Item.ClassName);
  finally
    Item.Free;
  end;
end.
