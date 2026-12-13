package pt.clovi.ts;

import java.util.HashMap;

/**
 * Lisbon / Setúbal FM stations by frequency, used when the radio gives no RDS name.
 * Only frequencies confirmed in public lists (station sites, Wikipedia, Streema).
 */
public class Stations {
    static final HashMap<Integer, String> BY_FREQ = new HashMap<>();
    static {
        Object[][] l = {
            {8760, "RDS Rádio"}, {8910, "Rádio Lezíria"}, {8950, "TSF"}, {8990, "RFM"}, {9060, "Mega Hits"}, {9090, "Popular FM"}, {9160, "Cidade FM"}, {9200, "Amália"},
            {9320, "RFM"}, {9740, "Comercial"}, {9780, "Radar"}, {9870, "Observador"},
            {10030, "Antena 3"}, {10300, "Smooth FM"}, {10390, "Sesimbra FM"}, {10430, "M80"},
            {10540, "Cascais"}, {10640, "Capsão"}, {10660, "RFM"}, {10680, "RFM"},
        };
        for (Object[] e : l) BY_FREQ.put((Integer) e[0], (String) e[1]);
    }

    /** Name for a frequency written as "98.70", "98.7", "9870" or "987"; null if unknown. */
    public static String name(String freq) {
        if (freq == null) return null;
        try {
            String f = freq.trim().replace(',', '.');
            int v;
            if (f.contains(".")) v = (int) Math.round(Double.parseDouble(f) * 100);
            else { v = Integer.parseInt(f); if (v < 2000) v *= 10; }
            return BY_FREQ.get(v);
        } catch (Throwable t) { return null; }
    }
}
