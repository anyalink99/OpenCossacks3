## What's New in v0.5.2

### Sound Now Matches the Original Game
v0.5.1 made the sound closer to the original, but players noticed that the highest tones were now missing, so sounds were duller than in the original. Some also heard short knocks, like a few taps of a wooden hammer, during longer sounds such as the diplomatic center.

Both are fixed. We recorded the same sounds from the original game and from OpenCossacks3 and compared them:

- **Highs are back:** OpenCossacks3 now plays sound through Windows the same way the original game does, so it keeps the same high tones as the original, no more and no less.
- **No more knocks:** sound had too little buffer on some computers and briefly cut out. It now has as much buffer as the original game. Sounds start just as quickly as in the original.

### Long Network Games No Longer Fall Apart
In big, long network games, after the 15th minute, a player on OpenCossacks3 could suddenly stop affecting the game. Their orders did not reach the other players, or the other players' screens froze, while the game itself went on without any error.

The cause was a memory safeguard in the original game's scripts. Once the game uses more than 2.5 GB of memory, it throws away the replay and switches off the recording of the match. The same recording also sends every order and every update over the network, so after that the player's side stops sending anything. We checked it with two copies of the original game: it breaks the network game there too. The original rarely reaches 2.5 GB, but OpenCossacks3 needs more memory in big battles and reached it in most long games.

OpenCossacks3 is a 64-bit program and is not limited to 4 GB of memory like the original, so it does not need this safeguard. It is now switched off in OpenCossacks3 only. You can still play together with players on the original game, and the replay of a long match is kept.

### Clearer Updates in OpenCossacks3Updater
- The version shown next to the title is now always the version of the updater itself.
- When a newer version is out, the updater says so under the title and offers **Download**. It then opens the updater of the new version, which installs it.
