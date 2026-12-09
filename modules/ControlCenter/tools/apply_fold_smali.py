#!/usr/bin/env python3
"""Puts the Fold hooks (FoldPrefs.*) into ControlCenter 3.08's smali. Every insertion is anchored on an exact
instruction inside one method and must match exactly once; new labels start with :fold_ so they never collide
with baksmali's address labels. usage: apply_fold_smali.py <smali/dev/flexy/controlcenter>"""
import sys, os

D = sys.argv[1]
FP = 'Ldev/flexy/controlcenter/FoldPrefs;->'


def method_span(s, sig):
    i = s.index('\n.method ', 0)
    key = ' ' + sig + '\n'
    starts = [k for k in range(len(s)) if s.startswith('.method ', k) and s[k:s.index('\n', k) + 1].endswith(key)]
    assert len(starts) == 1, (sig, len(starts))
    a = starts[0]
    b = s.index('.end method', a)
    return a, b


def edit(fname, sig, anchor, text, where='after', nth=None):
    p = os.path.join(D, fname)
    s = open(p).read()
    a, b = method_span(s, sig)
    body = s[a:b]
    if anchor is None:  # right after .registers
        k = body.index('\n', body.index('.registers')) + 1
        body = body[:k] + text + body[k:]
    else:
        cnt = body.count(anchor)
        if nth is None:
            assert cnt == 1, (fname, sig, anchor, cnt)
            k = body.index(anchor)
        else:
            k = -1
            for _ in range(nth + 1):
                k = body.index(anchor, k + 1)
        if where == 'after':
            k = body.index('\n', k) + 1
        else:
            k = body.rindex('\n', 0, k) + 1
        body = body[:k] + text + body[k:]
    s = s[:a] + body + s[b:]
    open(p, 'w').write(s)


def block(*lines):
    return ''.join('    ' + l + '\n\n' if l and not l.startswith(':') else ('    ' + l + '\n' if l else '\n') for l in lines)


# ControlCenter.onSplitState: FixedBackdrop and the switch's split handling
edit('ControlCenter.smali', 'onSplitState(Landroid/view/View;I)V', None,
     block('', 'invoke-static {p0, p1}, ' + FP + 'onSplitState(Landroid/view/View;I)V'))

# SystemBlur.dimDrive: full dim while NcSwitch replays the opening
edit('SystemBlur.smali', 'dimDrive(F)F', None,
     block('', 'invoke-static {}, ' + FP + 'replaying()Z', 'move-result v0', 'if-eqz v0, :fold_not_replaying',
           'const/high16 v0, 0x3f800000    # 1.0f', 'return v0', ':fold_not_replaying'))
# SystemBlur.onBuilder: One UI's window tint arguments (big screens)
p = os.path.join(D, 'SystemBlur.smali')
s = open(p).read()
sig_ob = [l for l in s.split('\n') if l.startswith('.method private static onBuilder(')]
assert len(sig_ob) == 1, sig_ob
ob = sig_ob[0].split(' ')[-1]
edit('SystemBlur.smali', ob, 'sget-object v2, Ldev/flexy/controlcenter/SystemBlur;->BG_ARGS:[Ljava/lang/Object;\n\n'
     '    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke',
     block('invoke-static {v2}, ' + FP + 'tintArgs([Ljava/lang/Object;)[Ljava/lang/Object;', 'move-result-object v2'),
     where='after')
# SystemBlur.write: One UI's window blur radius
wr = [l for l in s.split('\n') if l.startswith('.method private static write(')]
assert len(wr) == 1, wr
edit('SystemBlur.smali', wr[0].split(' ')[-1], 'invoke-virtual {v3, p0, v0}, Ljava/lang/reflect/Field;->setFloat(Ljava/lang/Object;F)V',
     block('invoke-static {v0}, ' + FP + 'windowBlur(F)F', 'move-result v0'), where='before')

C = 'CCView.smali'
edit(C, 'drawNotifBand(Landroid/graphics/Canvas;)V', 'invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setAlpha(I)V',
     block('invoke-static {v0}, ' + FP + 'scrimAlpha(I)I', 'move-result v0'), where='before')
DS = 'drawSafely(Landroid/graphics/Canvas;)V'
edit(C, DS, 'invoke-static {v4}, Ldev/flexy/controlcenter/CCView;->noteDim(F)V',
     block('invoke-static {v4}, ' + FP + 'ccDim(F)F', 'move-result v4'), where='after')
edit(C, DS, 'invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setAlpha(I)V',
     block('invoke-static {v4}, ' + FP + 'scrimAlpha(I)I', 'move-result v4'), where='before')
edit(C, DS, 'invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setAlpha(I)V',
     block('invoke-static {v4}, ' + FP + 'scrimAlpha(I)I', 'move-result v4'), where='before')
# the Control Center's own backdrop is skipped while the panels slide (to the updateEdge step, :goto_244)
edit(C, DS, 'iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->tablet:Z',
     '    invoke-static {}, ' + FP + 'ccBackdropOff()Z\n\n    move-result v4\n\n    if-nez v4, :goto_244\n\n'
     '    move-object/from16 v0, p0\n\n', where='before')
edit(C, DS, 'invoke-virtual/range {v4 .. v11}, Ldev/flexy/controlcenter/BackdropPainter;->drawBand(Landroid/graphics/Canvas;FFFFFZ)Z',
     block('invoke-static {v6}, ' + FP + 'band(F)F', 'move-result v6', 'invoke-static {v7}, ' + FP + 'band(F)F',
           'move-result v7'), where='before')
edit(C, 'drawStatusRow(Landroid/graphics/Canvas;Landroid/graphics/Canvas;F)V', None,
     block('', 'invoke-static {p3}, ' + FP + 'ccStatus(F)F', 'move-result p3'))
edit(C, 'rowsWanted()Z', None,
     block('', 'invoke-static {}, ' + FP + 'rowsOff()Z', 'move-result v0', 'if-eqz v0, :fold_rows_on', 'const/4 v0, 0x0',
           'return v0', ':fold_rows_on'))
edit(C, 'startSwipe(Landroid/view/MotionEvent;F)V', None,
     block('', 'invoke-static {p0, p1, p2}, ' + FP + 'startToNc(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;F)Z',
           'move-result v0', 'if-eqz v0, :fold_no_switch', 'const/16 v0, 0x8',
           'iput v0, p0, Ldev/flexy/controlcenter/CCView;->target:I',
           'invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V', 'return-void', ':fold_no_switch'))
edit(C, 'onTouchEvent(Landroid/view/MotionEvent;)Z', None,
     block('', 'invoke-static {p0, p1}, ' + FP + 'ccTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z',
           'move-result v0', 'if-eqz v0, :fold_cc_touch', 'const/4 v0, 0x1', 'return v0', ':fold_cc_touch'))

# settings transport
SP = 'SettingsProvider.smali'
s = open(os.path.join(D, SP)).read()
q = [l for l in s.split('\n') if l.startswith('.method public query(')]
u = [l for l in s.split('\n') if l.startswith('.method public update(')]
assert len(q) == 1 and len(u) == 1
edit(SP, q[0].split(' ')[-1], 'invoke-static {v6, v1}, Ldev/flexy/controlcenter/GlassLook;->packWith(Landroid/content/Context;I)I',
     block('move-result v1', 'invoke-static {v6, v1}, ' + FP + 'packWith(Landroid/content/Context;I)I'), where='after')
edit(SP, u[0].split(' ')[-1], 'invoke-static {v0, p1, p2}, Ldev/flexy/controlcenter/NcIcons;->update(',
     block('invoke-static {v0, p2}, ' + FP + 'update(Landroid/content/Context;Landroid/content/ContentValues;)Z',
           'move-result v1', 'if-eqz v1, :fold_no', 'const/4 v1, 0x1', 'return v1', ':fold_no'), where='before')
edit('Symbols.smali', 'query(Landroid/content/Context;)Ldev/flexy/controlcenter/Symbols$Row;',
     'invoke-static {v1}, Ldev/flexy/controlcenter/GlassLook;->unpack(I)I',
     block('invoke-static {v1}, ' + FP + 'unpack(I)I', 'move-result v1'), where='before')
# settings app: the "Складные телефоны" section after the motion section
edit('SettingsActivity.smali', 'buildMain(Landroid/widget/LinearLayout;)V',
     'invoke-static {p0, v0, p1}, Ldev/flexy/controlcenter/Haptics;->mainRow(',
     block('invoke-static {p0, p1}, ' + FP + 'addSection(Landroid/app/Activity;Landroid/widget/LinearLayout;)V'), where='after')
print('ok')
