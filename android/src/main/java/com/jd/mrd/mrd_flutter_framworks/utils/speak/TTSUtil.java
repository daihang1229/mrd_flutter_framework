package com.jd.mrd.mrd_flutter_framworks.utils.speak;

/**
 * 语音合成工具类
 *
 * @author YadiYan
 */
public class TTSUtil {
    private static ITTS mTTS;

    public static void init() {
        if (mTTS == null) {
            mTTS = new SystemTTS();
        }
    }

    public static void speak(final String text) {
        init();
        mTTS.speak(text);
    }

    public static int stop() {
        init();
        return mTTS.stop();
    }
}
