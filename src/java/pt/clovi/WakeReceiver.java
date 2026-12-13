package pt.clovi;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;

/**
 * When the radio is switched on (boot, wake from sleep, ignition on) and the
 * system goes back to the FM radio, bring this app to the front instead of the
 * original radio screen. If the last source was something else (music, maps…),
 * nothing happens.
 */
public class WakeReceiver extends BroadcastReceiver {
    static long sLast;

    @Override
    public void onReceive(Context context, Intent intent) {
        try {
            String act = intent.getAction();
            if (act == null) return;
            if (act.equals("android.intent.action.ACC_EVENT") && intent.getIntExtra("android.intent.extra.ACC_STATE", 1) == 0) return;
            if (act.equals("android.car.action.ENTER_SLEEP")) return;
            long now = System.currentTimeMillis();
            if (now - sLast < 15000) return;
            sLast = now;
            final Context app = context.getApplicationContext();
            final Handler h = new Handler(Looper.getMainLooper());
            sOpens = 0;
            Ui.sSettled = false;
            // Check every 3 s for 60 s while the system brings the radio back.
            for (int k = 1; k <= 20; k++) {
                h.postDelayed(new Runnable() {
                    public void run() { check(app); }
                }, k * 3000L);
            }
        } catch (Throwable ignored) { }
    }

    static int sOpens;

    static void check(Context app) {
        try {
            if (Ui.sSettled || Ui.sResumed || sOpens >= 4) return;
            Class<?> c = Class.forName("android.car.app.radio.manager.RadioManager");
            Object m = c.getMethod("getInstance").invoke(null);
            if (m == null) return;
            int src = (Integer) m.getClass().getMethod("getCurrentSource").invoke(m);
            if (src != 0x10000) return;
            sOpens++;
            Intent i = new Intent();
            i.setClassName(app.getPackageName(), "android.car.app.radio.RadioMain");
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT | 0x00010000);
            app.startActivity(i);
        } catch (Throwable ignored) { }
    }
}
