package pt.clovi.ts;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.Parcel;
import com.ts.main.common.ITsRadioCommon;

/**
 * Talks to the radio of the head unit through the service that the
 * manufacturer's own app (com.ts.MainUI) offers to its launcher and widgets.
 */
public class Radio {
    public static ITsRadioCommon r;
    public static IBinder common;
    static boolean sBinding;
    public static Runnable sOnConnected;

    public static void connect(Context c) {
        if (r != null || sBinding) return;
        sBinding = true;
        try {
            Intent i = new Intent("android.intent.action.MAIN_UI");
            i.setPackage("com.ts.MainUI");
            c.getApplicationContext().bindService(i, new ServiceConnection() {
                public void onServiceConnected(ComponentName n, IBinder b) {
                    sBinding = false;
                    common = b;
                    try {
                        Parcel d = Parcel.obtain(), rep = Parcel.obtain();
                        d.writeInterfaceToken("com.ts.main.common.ITsCommon");
                        d.writeString("Radio");
                        b.transact(55, d, rep, 0);
                        rep.readException();
                        IBinder radio = rep.readStrongBinder();
                        d.recycle();
                        rep.recycle();
                        r = ITsRadioCommon.Stub.asInterface(radio);
                    } catch (Throwable t) { r = null; }
                    if (sOnConnected != null) sOnConnected.run();
                }
                public void onServiceDisconnected(ComponentName n) { r = null; }
            }, Context.BIND_AUTO_CREATE);
        } catch (Throwable t) { sBinding = false; }
    }

    public static boolean ok() { return r != null; }

    /** Source the head unit is playing (1 = radio), or -1 if unknown. */
    public static int workMode() {
        if (common == null) return -1;
        Parcel d = Parcel.obtain(), rep = Parcel.obtain();
        try {
            d.writeInterfaceToken("com.ts.main.common.ITsCommon");
            common.transact(10, d, rep, 0);
            rep.readException();
            return rep.readInt();
        } catch (Throwable t) { return -1; }
        finally { d.recycle(); rep.recycle(); }
    }

    public static int disp(int i) { try { return r.Radio_GetDisp(i); } catch (Throwable t) { return -1; } }

    public static int band() { return disp(2); }            // 0-2 FM1-3, 3 = FM4/OIRT, >=4 AM
    public static boolean isAm() { return band() >= 4; }
    public static int mem() { return disp(3); }             // selected preset 1-6, 0 none

    public static String freqText(int raw) {
        if (raw <= 0) return null;
        if (isAm()) return String.valueOf(raw);
        return String.format(java.util.Locale.ROOT, "%d.%02d", raw / 100, raw % 100);
    }

    public static String freq() { return freqText(disp(1)); }

    public static String presetFreq(int i) { return freqText(disp(6 + i)); }   // i = 0..5

    /** RDS name stored with preset i (0..5), or null. */
    public static String presetName(int i) {
        if (isAm()) return null;
        try {
            String s = r.Radio_GetMemPsName(i + 1);
            if (s != null && s.length() > 1 && s.charAt(0) == 1) {
                String n = Names.clean(s.substring(1, Math.min(9, s.length())));
                return n.length() > 0 ? n : null;
            }
        } catch (Throwable ignored) { }
        return null;
    }

    public static String ps() {
        try {
            String s = Names.clean(r.Radio_GetPsName());
            return s.length() > 0 ? s : null;
        } catch (Throwable t) { return null; }
    }

    public static boolean changed() { try { return r.Radio_GetDispUpdate() != 0; } catch (Throwable t) { return true; } }

    public static void radioSound() { try { r.Evc_evol_workmode_set(1); } catch (Throwable ignored) { } }
    public static void preset(int i) { try { r.Radio_TuneMset(i + 1); } catch (Throwable ignored) { } }
    public static void save(int i) { try { r.Radio_TuneMsave(i + 1); } catch (Throwable ignored) { } }
    public static void seek(boolean up) { try { r.Radio_TuneSearch(up ? 1 : 0); } catch (Throwable ignored) { } }
    public static void step(boolean up) { try { r.Radio_TuneStep(up ? 1 : 0); } catch (Throwable ignored) { } }
    public static void nextBand() { try { r.Radio_TuneBand(); } catch (Throwable ignored) { } }
    public static void scan() { try { r.Radio_TuneAms(); } catch (Throwable ignored) { } }
    public static void fm() { try { r.Radio_TuneBandFm(); } catch (Throwable ignored) { } }
    public static void am() { try { r.Radio_TuneBandAm(); } catch (Throwable ignored) { } }

    public static int flags() { try { return r.Radio_GetDispFlag(); } catch (Throwable t) { return 0; } }  // 1 ST, 2 ST on, 16 EON, 32 AF, 64 TA, 128 TP
    public static boolean rdsOn() { try { return r.FtSet_GetRDSen() != 0 && band() < 3; } catch (Throwable t) { return band() < 3; } }
    public static void volume() { try { r.Radio_VolWinShow(); } catch (Throwable ignored) { } }
    public static void stereo() { try { r.Radio_TuneStset(); } catch (Throwable ignored) { } }
    public static void eq() { try { r.Radio_TurnToEq(); } catch (Throwable ignored) { } }
    public static void af() { try { r.Radio_RdsAf(); } catch (Throwable ignored) { } }
    public static void ta() { try { r.Radio_RdsTa(); } catch (Throwable ignored) { } }
    public static void pty(int i) { try { r.Radio_RdsPty(i); } catch (Throwable ignored) { } }
    public static String ptyName(int i) {
        if (i == 0) return "SEM PTY";
        try { String s = Names.clean(r.Radio_GetPtyStr(i)); return s.length() > 0 ? s : String.valueOf(i); } catch (Throwable t) { return String.valueOf(i); }
    }
    /** Number of tuning steps of the band, and the frequency (x100 FM / kHz AM) of a step. */
    public static int steps() { try { return r.GetRadio_T_Step(); } catch (Throwable t) { return 0; } }
    public static int stepFreq(int i) { try { return r.StepToFreq(i); } catch (Throwable t) { return -1; } }
    /** The radio tunes by step number (like dragging the original ruler). */
    public static void tuneStep(int i) { try { r.Radio_TuneFset(i); } catch (Throwable ignored) { } }

    /** Go to a frequency: find its step, then tune to that step. */
    public static void tuneTo(int raw) {
        int n = steps();
        if (n < 2) return;
        int f0 = stepFreq(0), f1 = stepFreq(1);
        if (f0 < 0 || f1 <= f0) return;
        int i = Math.round((raw - f0) / (float) (f1 - f0));
        i = Math.max(0, Math.min(n - 1, i));
        // correct for bands whose steps are not perfectly even
        for (int k = 0; k < 3; k++) {
            int f = stepFreq(i);
            if (f == raw || f < 0) break;
            int j = f < raw ? i + 1 : i - 1;
            if (j < 0 || j >= n) break;
            if (Math.abs(stepFreq(j) - raw) >= Math.abs(f - raw)) break;
            i = j;
        }
        tuneStep(i);
    }
    public static void off() { try { r.Evc_evol_workmode_set(0); } catch (Throwable ignored) { } }

    /** Best name for a frequency: typed by the user, else RDS. */
    public static String nameFor(String freq, String rds) {
        String m = Names.manual(freq);
        if (m != null) return m;
        if (rds != null) return Logos.display(rds);
        String l = Names.learned(freq);
        if (l != null) return Logos.display(l);
        return Stations.name(freq);   // no RDS name: use the frequency list
    }
}
