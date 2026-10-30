library StateProbe;
uses C3SeasonState, C3ScriptGlobals, C3MapState, C3PlayerState;
procedure Retain(S:TSeasonSet;L:TSeasonLibrary;C:C3ScriptGlobals.TScriptContext;M:TStateMap;U:TUpdateView;I:TSelectedIndex;G:TGUIStateView;P:TPlayers;V:TPlayer);
begin P.Item(0);P.Add;P.Clear;P.Save(nil);P.SavePartial(nil,0);P.Load(nil);V.Index;V.FriendAt(0);V.EnemyAt(0);V.AddFriend(V);V.AddEnemy(V);M.Save(nil);M.Load(nil,False);U.EndUpdate;I.SetIndex(0);G.Save(nil);C.GetTypes;C.SaveScripts(nil);C.LoadScripts(nil);C.LoadGlobals(nil);C.SaveGlobals(nil);C.CollectLibrary(False);C.CollectVariables(False);C.CountVariables;S.SetActive(0);S.Selected;S.ReadFromStream(nil);S.WriteToStream(nil);L.Find('');S:=TSeasonSet.Create;S.Free;end;
exports Retain;
begin end.
