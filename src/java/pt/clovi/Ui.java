package pt.clovi;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import java.lang.ref.WeakReference;

/** Visual changes on top of the original radio screen. */
public class Ui {
    // Colours of the new look
    static final int BG_TOP = 0xFF10141C, BG_BOTTOM = 0xFF06080C;
    static final int CARD = 0xFF2A3446;      // tint for the preset buttons and the middle panel
    static final int ACCENT = 0xFF3DDC97;    // P1..P6 labels
    static final int TEXT = 0xFFFFFFFF;

    // Resource ids of the original app
    static final int ID_LAYOUT_BG = 0x7f070026, ID_UP = 0x7f070044, ID_MAIN = 0x7f070027;
    static final int ID_PREV = 0x7f07000a, ID_BAND = 0x7f070020, ID_LOC = 0x7f070016;
    static final int ID_RULE_BG = 0x7f07001e, ID_BOTTOM = 0x7f070023, ID_PS = 0x7f070031;

    static WeakReference<Activity> sAct = new WeakReference<>(null);
    static String sMainFreq;

    static int id(Activity a, String name, int fallback) {
        int r = a.getResources().getIdentifier(name, "id", "android.car.app.radio");
        if (r == 0) r = a.getResources().getIdentifier(name, "id", a.getPackageName());
        return r != 0 ? r : fallback;
    }

    static WeakReference<View> sSkinned = new WeakReference<>(null);

    static boolean sResumed, sSettled;
    static long sResumedAt;

    public static void skin(Activity a) {
        try { sAct = new WeakReference<>(a); } catch (Throwable ignored) { }
        sResumed = true;
        sResumedAt = System.currentTimeMillis();
        askOverlay(a);
        try {
            if (android.os.Build.VERSION.SDK_INT >= 23
                    && a.checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") != 0
                    && !sAskedStorage) {
                sAskedStorage = true;
                a.requestPermissions(new String[]{"android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE"}, 77);
            }
        } catch (Throwable ignored) { }
        Vw.install(a);
    }

    static long sLastAction;
    static boolean sAskedStorage;
    static long sBandBusy;

    /**
     * The radio only changes band (FM1/FM2/FM3) when its own screen is in front.
     * So: show the original screen for a moment, press BAND there, come back.
     */
    static boolean sBandPending;

    public static void band(final Activity a) {
        try {
            long now = System.currentTimeMillis();
            if (now - sBandBusy < 1200) return;
            sBandBusy = now;
            sLastAction = 0;
            sBandPending = true;
            android.content.Intent o = new android.content.Intent();
            o.setClassName("android.car.app.radio", "android.car.app.radio.RadioMain");
            o.addFlags(0x10000000 | 0x00010000); // new task, no animation
            a.startActivity(o);
            // Safety net in case the pause signal does not come
            new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(new Runnable() {
                public void run() { if (sBandPending) bandStep(a); }
            }, 700);
        } catch (Throwable ignored) { }
    }

    /** The original screen is now in front: press BAND there and come straight back. */
    static void bandStep(final Activity a) {
        sBandPending = false;
        final android.os.Handler h = new android.os.Handler(android.os.Looper.getMainLooper());
        h.postDelayed(new Runnable() {
            public void run() {
                try {
                    Class<?> c = Class.forName("android.car.app.radio.manager.RadioManager");
                    Object m = c.getMethod("getInstance").invoke(null);
                    m.getClass().getMethod("btnBAND").invoke(m);
                } catch (Throwable ignored) { }
            }
        }, 120);
        h.postDelayed(new Runnable() {
            public void run() {
                try {
                    android.content.Intent i = new android.content.Intent(a, a.getClass());
                    i.addFlags(0x10000000 | 0x00020000 | 0x00010000); // reorder to front, no animation
                    a.startActivity(i);
                } catch (Throwable ignored) { }
            }
        }, 380);
    }

    /** Remember that the user just pressed one of our radio buttons. */
    public static void touched() { sLastAction = System.currentTimeMillis(); }

    static final View.OnTouchListener TOUCH = new View.OnTouchListener() {
        public boolean onTouch(View v, android.view.MotionEvent e) { touched(); return false; }
    };

    /** Mark every button of the bottom bar, without changing what it does. */
    static void watch(View v) {
        if (v == null) return;
        if (v.isClickable() || v.isLongClickable()) v.setOnTouchListener(TOUCH);
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) watch(g.getChildAt(i));
        }
    }

    /**
     * Some buttons (BAND…) make the system open the original radio screen.
     * If we lose the screen right after one of our buttons was pressed, come back.
     */
    /** Opening by itself when the car starts needs the "display over other apps" permission. */
    static void askOverlay(final Activity a) {
        try {
            if (android.os.Build.VERSION.SDK_INT < 23) return;
            if (android.provider.Settings.canDrawOverlays(a)) return;
            final android.content.SharedPreferences p = a.getSharedPreferences("clovi_ui", 0);
            if (p.getBoolean("asked_overlay", false)) return;
            p.edit().putBoolean("asked_overlay", true).apply();
            new android.app.AlertDialog.Builder(a)
                .setTitle("Abrir ao ligar o carro")
                .setMessage("Para a Rádio Logos abrir sozinha quando ligas o carro, ativa \"Sobrepor a outras aplicações\" no ecrã seguinte.")
                .setPositiveButton("Ativar", new android.content.DialogInterface.OnClickListener() {
                    public void onClick(android.content.DialogInterface d, int w) {
                        try {
                            android.content.Intent i = new android.content.Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION",
                                    android.net.Uri.parse("package:" + a.getPackageName()));
                            a.startActivity(i);
                        } catch (Throwable ignored) { }
                    }
                })
                .setNegativeButton("Agora não", null)
                .show();
        } catch (Throwable ignored) { }
    }

    public static void onPause(final Activity a) {
        sResumed = false;
        if (System.currentTimeMillis() - sResumedAt > 6000) sSettled = true;
        try {
            if (sBandPending) { bandStep(a); return; }
            if (System.currentTimeMillis() - sLastAction > 4000) return;
            final android.os.Handler h = new android.os.Handler(android.os.Looper.getMainLooper());
            for (long d : new long[]{600, 1500}) {
                h.postDelayed(new Runnable() {
                    public void run() {
                        try {
                            if (a.isFinishing()) return;
                            android.content.Intent i = new android.content.Intent(a, a.getClass());
                            i.addFlags(0x10000000 | 0x00020000);
                            a.startActivity(i);
                        } catch (Throwable ignored) { }
                    }
                }, d);
            }
        } catch (Throwable ignored) { }
    }

    static int rid(View root, String name, int fallback) {
        try {
            int r = root.getResources().getIdentifier(name, "id", "android.car.app.radio");
            if (r == 0) r = root.getResources().getIdentifier(name, "id", root.getContext().getPackageName());
            return r != 0 ? r : fallback;
        } catch (Throwable t) { return fallback; }
    }

    static void skinRoot(View root) {
        if (root == null || sSkinned.get() == root) return;
        View bg = root.findViewById(rid(root, "layoutBg", ID_LAYOUT_BG));
        if (bg == null) return;
        sSkinned = new WeakReference<>(root);
        try {
            bg.setBackgroundDrawable(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{BG_TOP, BG_BOTTOM}));
        } catch (Throwable ignored) { }
        try {
            View rule = root.findViewById(rid(root, "freqrule_bg", ID_RULE_BG));
            if (rule != null) rule.setAlpha(0.6f);
        } catch (Throwable ignored) { }
        try {
            View up = root.findViewById(rid(root, "up_layout", ID_UP));
            if (up instanceof ViewGroup) {
                ViewGroup g = (ViewGroup) up;
                for (int i = 0; i < g.getChildCount(); i++) {
                    View c = g.getChildAt(i);
                    if (c.getBackground() != null && c.getId() == View.NO_ID) tint(c.getBackground(), CARD);
                }
            }
        } catch (Throwable ignored) { }
        try {
            View bottom = root.findViewById(rid(root, "include1", ID_BOTTOM));
            if (bottom != null) bottom.setBackgroundColor(0xFF0B0E14);
        } catch (Throwable ignored) { }
    }

    static void tint(Drawable d, int color) {
        try {
            d.mutate().setColorFilter(color, PorterDuff.Mode.MULTIPLY);
        } catch (Throwable ignored) { }
    }

    /** Called every time a preset cell gets its text. */
    public static void cell(final FrameLayout cell, final TextView freqTv, String freqText) {
        Vw.refresh();
    }

    static Bitmap round(Bitmap b) {
        return b; // logos are shown as they are; most already have their own background
    }

    /** Called when the big frequency changes. */
    public static void mainFreq(final View mainView, String freqText) {
        sMainFreq = freqText;
        Vw.refresh();
    }

    static void refreshMain(View root) {
        try {
            Activity a = sAct.get();
            if (sMainFreq == null || root == null) return;
            final RelativeLayout up = (RelativeLayout) root.findViewById(rid(root, "up_layout", ID_UP));
            final View prev = root.findViewById(rid(root, "btn_prev", ID_PREV));
            final View band = root.findViewById(rid(root, "flag_loc", ID_LOC));
            if (up == null || prev == null || band == null) return;
            ImageView logo = (ImageView) up.findViewWithTag("clovi_main_logo");
            if (logo == null) {
                logo = new ImageView(up.getContext());
                logo.setTag("clovi_main_logo");
                logo.setScaleType(ImageView.ScaleType.FIT_CENTER);
                up.addView(logo, new RelativeLayout.LayoutParams(1, 1));
            }
            String name = Names.get(sMainFreq.replace(".", ""));
            Bitmap b = name == null ? null : Logos.forName(name);
            if (b == null) { logo.setVisibility(View.GONE); return; }
            logo.setImageBitmap(b);
            logo.setVisibility(View.VISIBLE);
            final ImageView fLogo = logo;
            up.post(new Runnable() {
                public void run() {
                    int[] u = new int[2], p = new int[2], bd = new int[2];
                    up.getLocationOnScreen(u);
                    prev.getLocationOnScreen(p);
                    band.getLocationOnScreen(bd);
                    int start = p[0] - u[0] + prev.getWidth() + 12;
                    int end = bd[0] - u[0] - 12;
                    int gap = end - start;
                    int size = Math.min(gap, (int) (up.getHeight() * 0.62f));
                    if (size < 48) { fLogo.setVisibility(View.GONE); return; }
                    RelativeLayout.LayoutParams lp = (RelativeLayout.LayoutParams) fLogo.getLayoutParams();
                    lp.width = size;
                    lp.height = size;
                    lp.addRule(RelativeLayout.CENTER_VERTICAL);
                    lp.addRule(RelativeLayout.ALIGN_PARENT_LEFT);
                    lp.leftMargin = start + (gap - size) / 2;
                    fLogo.setLayoutParams(lp);
                }
            });
        } catch (Throwable ignored) { }
    }

    /** After a logo download: redraw everything. */
    static void refreshNow() {
        Activity a = sAct.get();
        View r = sSkinned.get();
        if (a != null) Names.refreshAll(a.getWindow().getDecorView());
        else if (r != null) Names.refreshAll(r);
        Vw.refresh();
    }
}
