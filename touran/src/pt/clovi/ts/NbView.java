package pt.clovi.ts;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Typeface;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.Map;
import java.util.TreeMap;

/**
 * Previous / next station, as on recent VW radios: the logo (or name) of the
 * known station below or above the one playing. Tap = go there, long tap = seek.
 * Falls back to a plain arrow when no station is known on that side.
 */
public class NbView extends LinearLayout {
    public interface Tuner { void tune(int raw); }

    final boolean next;
    final TextView arrow, label;
    final ImageView logo;
    int target = -1;
    String shown = "";

    int dp(float v) { return (int) TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, getResources().getDisplayMetrics()); }

    public NbView(Context c, boolean next, final Runnable seek, final Tuner tuner) {
        super(c);
        this.next = next;
        setOrientation(VERTICAL);
        setGravity(Gravity.CENTER);
        arrow = new TextView(c);
        arrow.setText(next ? "›" : "‹");
        arrow.setTextColor(0xFFFFFFFF);
        arrow.setGravity(Gravity.CENTER);
        arrow.setIncludeFontPadding(false);
        arrow.setTypeface(Typeface.create("sans-serif-light", Typeface.NORMAL));
        logo = new ImageView(c);
        logo.setScaleType(ImageView.ScaleType.FIT_CENTER);
        logo.setAlpha(0.75f);
        label = new TextView(c);
        label.setTextColor(0xFFB9BEC7);
        label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
        label.setGravity(Gravity.CENTER);
        label.setSingleLine(true);
        label.setEllipsize(android.text.TextUtils.TruncateAt.END);
        addView(arrow, new LayoutParams(-1, -2));
        addView(logo, new LayoutParams(dp(86), dp(54)));
        addView(label, new LayoutParams(-1, -2));
        setOnClickListener(new OnClickListener() {
            public void onClick(View v) { if (target > 0) tuner.tune(target); else seek.run(); }
        });
        setOnLongClickListener(new OnLongClickListener() {
            public boolean onLongClick(View v) { seek.run(); return true; }
        });
        update(-1, null);
    }

    /** cur: playing frequency x100 (FM); known: frequency x100 -> station name. */
    public void update(int cur, TreeMap<Integer, String> known) {
        Map.Entry<Integer, String> e = null;
        if (cur > 0 && known != null) e = next ? known.higherEntry(cur) : known.lowerEntry(cur);
        String key = e == null ? "" : e.getKey() + "|" + e.getValue();
        if (key.equals(shown)) return;
        shown = key;
        if (e == null) {
            target = -1;
            arrow.setTextSize(TypedValue.COMPLEX_UNIT_SP, 60);
            logo.setVisibility(GONE);
            label.setVisibility(GONE);
            return;
        }
        target = e.getKey();
        Bitmap b = Logos.forName(e.getValue());
        arrow.setTextSize(TypedValue.COMPLEX_UNIT_SP, 26);
        logo.setVisibility(b != null ? VISIBLE : GONE);
        if (b != null) logo.setImageBitmap(b);
        String f = String.format(java.util.Locale.ROOT, "%.1f", target / 100.0);
        label.setText(b != null ? f : e.getValue() + "\n" + f);
        label.setSingleLine(b != null);
        label.setTextSize(TypedValue.COMPLEX_UNIT_SP, b != null ? 12 : 15);
        label.setVisibility(VISIBLE);
    }
}
