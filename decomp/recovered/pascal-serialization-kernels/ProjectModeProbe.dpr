library ProjectModeProbe;uses C3ProjectMode;procedure Force;begin TProject(nil).RestoreMode(0,False);end;exports Force;begin end.
