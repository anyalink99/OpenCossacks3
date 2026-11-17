library ActionDispatch;

uses Classes in '..\pascal-fast-classes-103\Classes.pas';

type
  TActionLayout = class(TBasicAction)
  published
    property OnExecute;
    property OnUpdate;
  end;

var
  ActionClass, LayoutClass: TClass;

procedure Keep;
begin
  ActionClass := TBasicAction;
  LayoutClass := TActionLayout;
end;

exports Keep;
begin
end.
