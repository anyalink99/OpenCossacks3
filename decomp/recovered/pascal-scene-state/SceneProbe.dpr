library SceneProbe;
uses C3SceneResources,C3MachineState,C3CompositeState,C3PlayerPayload;
procedure Retain(S:TSceneResources;M:TMachine;V:TValues;T:TState;E:TCompositeEnvironment;P:TPlayerPayload;L:TExtraList;Q:TPlayerScenarios);
begin P.Clear;P.SetBase(nil);P.ObjectCount;P.ObjectAt(0);Q.Load(nil,False);Q.Save(nil);P.Load(nil);P.Save(nil);L.Load(nil);L.Save(nil);E.Load(nil);E.Save(nil);M.Clear;M.PrepareLoad;M.ResetStates;M.DeleteStates;M.SelectName('');M.CurrentName;M.Add(T);M.EnsureGlobals;M.FreeGlobals;M.Load(nil);M.Save(nil);T.HasCode;V.Clear;V.Count;V.Parse('');V.Serialize(0);V.Save(nil,M);V.Load(nil,M);S.Save(nil);S.Load(nil);S.SetBasePath('');S.ScriptsFile;S.ScenarioFile;S.ObjectsFile;S.UIFile;S.UIOverrideFile;S.MachineFile;S.MapFile;S.TilesFile;S.DefinitionsFile;S.UnitsFile;end;
exports Retain;begin end.
