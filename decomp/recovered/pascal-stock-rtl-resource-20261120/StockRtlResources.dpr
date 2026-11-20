library StockRtlResources;

uses
  Classes in '..\pascal-fast-rtl-123\Classes.pas',
  SysUtils in '..\pascal-fast-rtl-123\SysUtils.pas',
  TypInfo in '..\pascal-fast-rtl-123\TypInfo.pas',
  Math in '..\pascal-fast-rtl-108\Math.pas';

type
  TWriterProbe = class(TWriter)
  public
    procedure SaveProperties(Instance: TPersistent);
  end;

procedure TWriterProbe.SaveProperties(Instance: TPersistent);
begin
  WriteProperties(Instance);
end;

function ProbeThread(Suspended: Boolean): TThread;
begin
  Result := TThread.Create(Suspended);
end;

function ProbeStrings(Identity: Integer; const Stamp: TDateTime): string;
begin
  Result := LoadStr(Identity) + FmtLoadStr(Identity, []) + TimeToStr(Stamp);
end;

procedure ProbeWriter(Writer: TWriterProbe; Component: TComponent);
begin
  Writer.SaveProperties(Component);
  Writer.WriteComponent(Component);
end;

exports ProbeThread, ProbeStrings, ProbeWriter;

begin
end.
