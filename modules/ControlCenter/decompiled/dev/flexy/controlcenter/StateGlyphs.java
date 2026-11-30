package dev.flexy.controlcenter;

/* loaded from: classes.dex */
final class StateGlyphs {
    private static final String P_LOCATION_OFF = "M480-91.17q-16.26 0-32.24-5.57-15.98-5.56-28.67-16.69-68.39-61.7-120.66-119.27-52.26-57.56-87.17-112.19-34.91-54.63-52.7-106.67-17.78-52.05-17.78-102.7 0-34.83 5.57-66.65 5.56-31.83 16.26-60.66L55-789.17Q41.87-802.3 41.87-820.5q0-18.2 13.13-31.33 13.13-13.13 31.33-13.13 18.19 0 31.32 13.13l742.22 742.22Q873-96.48 872.72-78.56q-.28 17.91-13.42 31.04-13.13 13.13-31.32 13.13-18.2 0-31.33-13.13L637.74-206.43q-26.13 27.13-52.83 52.91-26.69 25.78-44 40.09-12.69 11.13-28.67 16.69-15.98 5.57-32.24 5.57Zm269.48-253.57L560.61-533.61q2.74-6.3 3.89-12.76t1.15-13.63q0-35.83-24.91-60.74-24.91-24.91-60.74-24.91-7.17 0-13.63 1.15-6.46 1.15-12.76 3.89L268.17-826.04q44.7-35.31 98.98-54.24 54.28-18.94 112.85-18.94 134.35 0 236.78 93.52 102.44 93.53 102.44 251.44 0 51.39-17.15 103.02-17.16 51.63-52.59 106.5Z";
    private static final String P_MIC = "M480-374q-59.04 0-100.26-41.22-41.22-41.21-41.22-100.26v-236.04q0-59.05 41.22-100.26Q420.96-893 480-893q59.04 0 100.26 41.22 41.22 41.21 41.22 100.26v236.04q0 59.05-41.22 100.26Q539.04-374 480-374Zm-48.48 240v-76.78Q331.61-224.35 260.74-295t-86.57-171q-3.13-20.39 10.7-34.93 13.82-14.55 34.22-14.55 20.39 0 35 14.33 14.61 14.32 19.74 34.72 16.82 72.26 74.87 117.54 58.04 45.28 131.3 45.28 74.26 0 131.8-45.78 57.55-45.78 74.37-117.04 5.13-20.4 19.74-34.72 14.61-14.33 35-14.33 20.4 0 33.94 14.83 13.54 14.82 10.41 35.22-15.69 98.34-85.78 169.71t-171 84.94V-134q0 20.39-14.04 34.44Q500.39-85.52 480-85.52q-20.39 0-34.44-14.04-14.04-14.05-14.04-34.44Z";
    private static final String P_MIC_OFF = "M696.87-369.65q-17.39-9.7-22.52-29.02-5.13-19.33 3.43-36.72 5.31-9.31 9.24-19.54 3.94-10.24 5.94-20.98 5.13-20.39 21.72-31.11 16.58-10.72 36.97-7.33 17.57 2.83 28.29 16.81 10.71 13.98 8.15 31.54-3 20.17-9.09 39.63t-15.82 37.76q-9.7 17.39-29.31 23.02-19.61 5.63-37-4.06ZM534.26-565.74 376.22-723.22q-10.44-10.43-16.16-23.8-5.71-13.37-5.71-28.24v-5.65q0-49.44 38.39-80.76Q431.13-893 482.83-893q59.04 0 100.54 41.22 41.5 41.21 41.5 100.26v148.3q0 35.48-32.7 49.09-32.69 13.61-57.91-11.61ZM434.35-134v-77.22Q334.43-224.35 263.56-295 192.69-365.65 177-466q-3.13-20.39 10.69-34.93 13.83-14.55 34.22-14.55t35 14.33q14.61 14.32 19.74 34.72 16.83 72.26 74.87 117.54 58.05 45.28 131.31 45.28 39.08 0 74.11-13.32 35.02-13.33 62.28-36.85l70 70q-32.39 28.65-72.26 47.54-39.87 18.89-85.66 25.02V-134q0 20.39-14.04 34.44-14.04 14.04-34.43 14.04-20.4 0-34.44-14.04-14.04-14.05-14.04-34.44Zm324 42.65L84-765.7q-12.7-12.69-12.7-30.82 0-18.13 12.7-30.83 12.7-12.69 30.83-12.69t30.82 12.69L820-153q12.7 12.7 12.7 30.83T820-91.35q-12.7 12.7-30.83 12.7t-30.82-12.7Z";
    static final String ROUTE_CAR = "route.car";
    static final String ROUTE_HEADPHONES = "route.headphones";
    static final String ROUTE_SPEAKER = "route.speaker";
    static final String ROUTE_TV = "route.tv";
    private static boolean registered;

    private StateGlyphs() {
    }

    static void register() {
        if (!registered) {
            registered = true;
            GlyphData.add("mic", true, P_MIC, null, 0.0f);
            GlyphData.add("mic.slash", true, P_MIC_OFF, null, 0.0f);
            GlyphData.add("location.slash", true, P_LOCATION_OFF, null, 0.0f);
            GlyphData.alias("darkmode.on", "darkmode");
            GlyphData.alias("record.on", "record");
            GlyphData.alias("camera.off", "camera");
            GlyphData.alias("hotspot.off", "hotspot");
            Glyphs.slashed("hotspot.off", "hotspot", 0.45f);
            Glyphs.slashed("camera.off", "camera", 1.0f);
            Glyphs.inverted("darkmode", "darkmode", 0.39f);
            Glyphs.inverted("darkmode.on", "darkmode", 0.39f);
            GlyphData.alias("rotation.open", "rotation");
            GlyphData.alias(ROUTE_HEADPHONES, "headphones");
            GlyphData.alias(ROUTE_SPEAKER, "speaker.device");
            GlyphData.alias(ROUTE_CAR, "car");
            GlyphData.alias(ROUTE_TV, "tv");
            Symbols.add(ROUTE_HEADPHONES, "headphones", 1049672);
            Symbols.add(ROUTE_SPEAKER, "hifispeaker.fill", 1050447);
            Symbols.add(ROUTE_CAR, "car.fill", 1050201);
            Symbols.add(ROUTE_TV, "tv.fill", 1049782);
        }
    }

    static String routeGlyph(String str, boolean z) {
        if (str == null || z) {
            return null;
        }
        switch (str) {
        }
        return null;
    }
}
