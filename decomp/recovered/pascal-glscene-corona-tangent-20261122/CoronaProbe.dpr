library CoronaProbe;

uses GLImposter, CoronaTangent;

type
  TStockBuilderAccess = class(TGLStaticImposterBuilder);

function LookupClass: TClass;
begin
  Result := TCoronaLookupView;
end;

function CoronaClass: TClass;
begin
  Result := TGLStaticImposterBuilderCorona;
end;

function BuilderClass: TClass;
begin
  Result := TGLStaticImposterBuilder;
end;

procedure ProbePrepare(Collection: TCoronaLookupView);
begin
  Collection.PrepareCoronaTangentLookup;
end;

procedure ProbeStockBuilder(Builder: TStockBuilderAccess; Imposter: TImposter);
begin
  Builder.ComputeStaticParams(Imposter);
end;

exports LookupClass, CoronaClass, BuilderClass, ProbePrepare, ProbeStockBuilder;

begin
end.
