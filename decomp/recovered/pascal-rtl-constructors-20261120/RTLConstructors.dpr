library RTLConstructors;

uses
  Windows,
  Contnrs in '..\pascal-stock-support-20261120\Contnrs.pas',
  SyncObjs in '..\pascal-stock-support-20261120\SyncObjs.pas';

function KeepDefaultObjects: TObjectList;
begin
  Result := TObjectList.Create;
end;

function KeepObjects(OwnsObjects: Boolean): TObjectList;
begin
  Result := TObjectList.Create(OwnsObjects);
end;

function KeepOrdered: TOrderedList;
begin
  Result := TOrderedList.Create;
end;

function KeepEvent(Attributes: PSecurityAttributes; ManualReset, InitialState: Boolean;
  const Name: string): TEvent;
begin
  Result := TEvent.Create(Attributes, ManualReset, InitialState, Name);
end;

function KeepSimpleEvent: TSimpleEvent;
begin
  Result := TSimpleEvent.Create;
end;

exports KeepDefaultObjects, KeepObjects, KeepOrdered, KeepEvent, KeepSimpleEvent;

begin
end.
