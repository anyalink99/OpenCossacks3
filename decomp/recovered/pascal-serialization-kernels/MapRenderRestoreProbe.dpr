library MapRenderRestoreProbe;uses C3MapRenderRestore;procedure Force;begin TTextures(nil).Prepare;TRenderer(nil).Prepare(nil);end;exports Force;begin end.
