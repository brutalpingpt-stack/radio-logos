package pt.clovi.ts;

import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;

/**
 * When the car is switched on (or the unit boots), watch for about 45 s:
 * if the head unit resumes the radio, show our screen instead of the original one.
 */
public class AutoStart extends Service {
    static final long WINDOW = 45000, EVERY = 1000;
    final Handler h = new Handler(Looper.getMainLooper());
    long until;
    int opened, radioSeen;

    public static class Trigger extends BroadcastReceiver {
        @Override public void onReceive(Context c, Intent i) {
            if (!c.getSharedPreferences("clovi_auto", 0).getBoolean("on", true)) return;
            try { c.startService(new Intent(c, AutoStart.class)); } catch (Throwable ignored) { }
        }
    }

    @Override public IBinder onBind(Intent i) { return null; }

    @Override
    public int onStartCommand(Intent i, int flags, int id) {
        until = System.currentTimeMillis() + WINDOW;
        opened = 0;
        radioSeen = 0;
        Radio.connect(this);
        h.removeCallbacks(check);
        h.postDelayed(check, 1500);
        return START_NOT_STICKY;
    }

    final Runnable check = new Runnable() {
        public void run() {
            if (System.currentTimeMillis() > until || opened >= 4) { stopSelf(); return; }
            Radio.connect(AutoStart.this);
            if (Radio.workMode() == 1 && !MainActivity.sVisible) {
                // give the head unit a moment to show its own radio first, then go on top
                if (++radioSeen >= 2) {
                    opened++;
                    radioSeen = 0;
                    try {
                        startActivity(new Intent(AutoStart.this, MainActivity.class)
                            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_REORDER_TO_FRONT | Intent.FLAG_ACTIVITY_NO_ANIMATION));
                    } catch (Throwable ignored) { }
                }
            } else radioSeen = 0;
            h.postDelayed(this, EVERY);
        }
    };

    @Override public void onDestroy() { h.removeCallbacks(check); super.onDestroy(); }
}
