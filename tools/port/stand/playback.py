"""Do the replays of a match load, and does the playback end as the match did?

  playback.py saves NAME             pauses.py pair has made save<i>.map on two copies in one pause: what do they hold?
  playback.py NAME [COPY] [SPEED]    match.py --replay 1 --out NAME has saved them; COPY 0 is the host's, SPEED the time factor

One copy with the same mod (or without, as in the match) loads the replay from its main menu and plays it to its last
package; there the units are compared with those that the recording copy had when it saved (verify.json).
"""
import json
import math
import shutil
import sys
import time


# the state of the autosave, which runs in the main thread (gamemod.py puts gui.script into it). A call of UserProfileSaveReplay by
# the script of a command itself would stop the game for ever (port/DETERMINISM.md 5.16)
SAVE = "_map_RestoreSettings;\nvar repName : String = 'stand';\nvar repMap : String = gMap.name;\n%s(repName, repMap);\n"
CALL = "GUIDelayExecuteState('DoAutoSave', 0.05);\nres := 'n=1';\n"


def save(copy, commands, to, seconds=120):
    """lets COPY save its replay and moves it to the file TO; the seconds it took, None without a file"""
    f, t = profile(copy) / 'replays' / 'stand.rep', time.time()
    f.unlink(missing_ok=True)
    f.parent.mkdir(exist_ok=True)
    (copy.save / 'gui.script').write_text(SAVE % ('_misc_SaveReplay' if copy.save.name.endswith('m') else 'UserProfileSaveReplay'))   # as its dialog
    commands(copy, CALL)
    size = -1
    while time.time() - t < seconds:
        time.sleep(.5)
        new = f.stat().st_size if f.exists() else -1
        if new > 0 and new == size:
            shutil.copy2(f, to)
            f.unlink()
            (copy.save / 'gui.script').unlink(missing_ok=True)
            return round(time.time() - t, 1)
        size = new
    return None


def profile(copy):
    return sorted(p for p in copy.save.glob('profiles/*') if p.is_dir())[0]


def compare(want, got):
    """two lists of objects {uid: [player, uid, type, state, x, z ...]} (net.OBJECTS), as numbers for the summary"""
    a, b = ({int(k): v for k, v in x.items() if 'dead=True' not in v} for x in (want, got))      # the living
    both = set(a) & set(b)
    try:
        d = sorted(math.dist([float(x) for x in a[k][4:6]], [float(x) for x in b[k][4:6]]) for k in both)
    except ValueError:
        d = []
    share = lambda r: round(100 * sum(x > r for x in d) / max(len(d), 1), 2)   # noqa: E731
    hp = lambda v: next((x for x in v if str(x).startswith('hp=')), None)      # noqa: E731
    return {'other hit points, %': round(100 * sum(hp(a[k]) != hp(b[k]) for k in both) / max(len(both), 1), 2), 'recorded': len(a), 'played': len(b), 'missing': len(set(a) - both), 'extra': len(set(b) - both),
            'other type or owner': sum((a[k][0], a[k][2]) != (b[k][0], b[k][2]) for k in both),
            '> 1, %': share(1), '> 4, %': share(4), '> 16, %': share(16), 'farthest': round(d[-1], 2) if d else None}


TRAP = """if (gInterface.gamemode<>gc_gamemode_mainmenu) and (gMap.gamestage=2) and (not IsFileExists(GetAppSaveDirectoryPath+'bench\\held%d.txt')) then
begin
   SetProgressingPauseMode(True);
   CloseFile(OpenFileWrite(GetAppSaveDirectoryPath+'bench\\held%d.txt'));
end;
"""


def saves(name):
    """the two saves of one pause, each loaded in a copy of its own that stands still at its first tick; the units against the
    lists of the two copies from that pause, and the two saves against each other"""
    import match as M
    raw = M.RAW / ('m-' + name)
    o, pair = json.loads((raw / 'meta.json').read_text())['o'], json.loads((raw / 'pair.json').read_text())
    M.with_gamemod(o['gamemod'])
    M.lock('take')
    M.run.DESKTOP = M.run.open_hidden_desktop()
    got, out = [], {}
    try:
        for n, i in enumerate(pair['copies']):
            c = M.Copy(0, M.net.EXES['original'])
            try:
                c.start()
                c.wait_for(lambda a: a.get('state') not in (None, ''), timeout=240)
                shutil.copy2(raw / ('save%d.map' % i), profile(c) / 'saves' / 'stand.map')
                old, t = c.put_bot, TRAP % (n, n)
                c.put_bot = lambda text, old=old, t=t: old(t + text)
                t0 = time.time()
                M.commands(c, "gint_gui_progresstick := 19;\nUserProfileRefreshSavesList;\nUserProfileLoadMap('stand');\nres := 'n=1';\n", timeout=120)
                while not (c.save / 'bench' / ('held%d.txt' % n)).exists() and c.alive() and time.time() - t0 < 180:
                    time.sleep(.3)
                a, _, _ = M.net.objects([c], settle=1, resume=False)
                got.append(a[0])
                out['copy %d' % i] = {'seconds to load': round(time.time() - t0, 1), 'game time in the save': a[0][1],
                                      'game time of the copy in the pause': pair['lists'][n][1],
                                      'the save against the copy that wrote it': compare(pair['lists'][n][2], a[0][2]),
                                      'players': M.commands(c, M.S.ENDING)}
            finally:
                if c.alive():
                    c.p.kill()
                time.sleep(2)
        out['host against client, in the match'] = compare(pair['lists'][0][2], pair['lists'][1][2])
        out['host against client, by the saves'] = compare(got[0][2], got[1][2])
        for r in (4, 16):                                  # are they the same units?
            a, b = far(pair['lists'][0][2], pair['lists'][1][2], r), far(got[0][2], got[1][2], r)
            out['units more than %d apart: in the match, by the saves, in both' % r] = [len(a), len(b), len(a & b)]
    finally:
        M.lock('free')
    (raw / 'pair-result.json').write_text(json.dumps(out))
    print(json.dumps(out, indent=1))


def far(a, b, r):
    """the living units (of both lists) that are more than R apart"""
    a, b = ({int(k): v for k, v in x.items()} for x in (a, b))
    return {k for k in set(a) & set(b) if 'dead=True' not in a[k] + b[k]
            and math.dist([float(x) for x in a[k][4:6]], [float(x) for x in b[k][4:6]]) > r}


def main(argv):
    if argv[0] == 'saves':
        return saves(argv[1])
    import match as M
    name, i, speed = argv[0], int((argv + ['0'])[1]) if len(argv) > 1 else 0, float(argv[2]) if len(argv) > 2 else 8
    raw = M.RAW / ('m-' + name)
    o = json.loads((raw / 'meta.json').read_text())['o']
    if o['gamemod']:
        M.with_gamemod(o['gamemod'], replay=True)
    M.lock('take')
    M.run.DESKTOP = M.run.open_hidden_desktop()
    c, out = M.Copy(0, M.net.EXES['original']), {}
    try:
        c.start()
        c.wait_for(lambda a: a.get('state') not in (None, ''), timeout=240)
        dst = profile(c) / 'replays' / 'stand.rep'
        dst.parent.mkdir(exist_ok=True)
        shutil.copy2(raw / ('rec%d.rep' % i), dst)
        t0 = time.time()
        M.commands(c, "UserProfileRefreshReplaysList;\nUserProfileLoadReplay('stand');\nres := 'n=1';\n")
        state = "res := 'gt='+FloatToStr(GetGameTime)+'|total='+FloatToStr(GetTotalTime)+'|started='+IntToStr(gMap.gamestage);\n"
        want = json.loads((raw / 'verify.json').read_text())[i]
        last, moved = None, time.time()
        out['recorded until'] = want[1]
        while c.alive() and time.time() - moved < 60:
            time.sleep(.5)
            try:
                a = M.commands(c, state, timeout=60)
            except (TimeoutError, RuntimeError) as e:
                out['no answer'] = repr(e)
                break
            gt = float(a['gt'])
            if last is None and gt > 0 and a['started'] == '2':
                out['seconds to load'] = round(time.time() - t0, 1)
                M.commands(c, 'SetTimeSpeedFactor(%g);' % speed)
            if gt != last and a['started'] == '2':
                last, moved = gt, time.time()
            if gt > want[1] - 8 and speed > 1:             # slowly to the very moment of the list
                speed = 1
                M.commands(c, 'SetTimeSpeedFactor(1);')
            if gt >= want[1] - .15:
                break
        M.commands(c, 'SetProgressingPauseMode(True);')
        got, _, _ = M.net.objects([c], settle=1, resume=False) if c.alive() else ([(None, 0, {}, 0)], 0, 0)
        out.update({'alive': c.alive(), 'played until': got[0][1], 'units': compare(want[2], got[0][2])})
        p = M.commands(c, M.S.ENDING)
        import matchdata
        out['players'] = matchdata.players_end([p])
        log = M.desync.Logs(c).path
        if log:
            shutil.copy2(log, raw / ('playback%d.log' % i))
    finally:
        if c.alive():
            c.p.kill()
        M.lock('free')
    (raw / ('playback%d.json' % i)).write_text(json.dumps(out))
    print(json.dumps(out, indent=1))


if __name__ == '__main__':
    main(sys.argv[1:])
