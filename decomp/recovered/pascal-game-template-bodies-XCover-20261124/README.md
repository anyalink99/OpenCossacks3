# XCover scalar setters and squared-distance caches

Five setters store a Single and update its Single squared value from the stored field. The two pairs share borrowed object views. Their First/Second names distinguish offsets; only TXCoverManager.SetDepthMax has an independent native method name. The views describe existing game objects. Allocation, initialization and their consumers remain native. These methods require no external calls or data.

Run the experiment verifier to compile the methods and check their MAP, CFG and exact replay. To change the cache policy, edit CoverDistances.pas and rebuild the full EXE by the source-edit workflow in CONTRIBUTING.md. Runtime and source-edit validation are pending.
