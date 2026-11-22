library RegistryProbe;

uses GLImposter, ImposterFill;

function BuilderClass: TClass;
begin
  Result := TGLImposterBuilder;
end;

function StaticBuilderClass: TClass;
begin
  Result := TGLStaticImposterBuilder;
end;

function ImposterClass: TClass;
begin
  Result := TImposter;
end;

function StaticImposterClass: TClass;
begin
  Result := TStaticImposter;
end;

function FillViewClass: TClass;
begin
  Result := TImposterFillView;
end;

function ProbeFillRatio(Instance: TImposterFillView): Single;
begin
  Result := Instance.TextureFillRatio;
end;

exports BuilderClass, StaticBuilderClass, ImposterClass, StaticImposterClass,
  FillViewClass, ProbeFillRatio;

begin
end.
