# Debug drawing geometry

DebugDrawBox submits the twelve edges of a cube centered at X, Y, Z with the supplied half extent. Segment flattens two packed three-coordinate endpoints for the existing named debug-line API. DebugDrawAxis skips a direction of length at most 1E-6, otherwise normalizes it, marks the origin with a small box and draws the unit axis in the requested color. All geometry values are borrowed or local. The line submission API and vector arithmetic functions remain native dependencies.

Verify all three procedures with python decomp/experiments/game-template-bodies-DebugGeometry-20261125/verify.py. Edit DebugGeometry.pas to change the wire shapes or threshold and use the source-edit build in CONTRIBUTING.md. Visual checks of axis length, colors and the cube edges remain pending.
