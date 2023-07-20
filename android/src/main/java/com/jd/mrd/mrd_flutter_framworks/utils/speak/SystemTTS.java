package com.jd.mrd.mrd_flutter_framworks.utils.speak;

import android.speech.tts.TextToSpeech;
import android.text.TextUtils;

import com.jd.mrd.mrdframework.core.MrdApplication;

import java.util.Locale;

class SystemTTS implements ITTS {
    SystemTTS() {
        getTTSInstance(Locale.CHINESE);
    }

    private static TextToSpeech tts;

    private static TextToSpeech getTTSInstance(final Locale loc) {
        if (tts == null) {
            tts = new TextToSpeech(MrdApplication.getInstance(), new TextToSpeech.OnInitListener() {
                @Override
                public void onInit(int status) {
                    if (status == TextToSpeech.SUCCESS) {
                        tts.setLanguage(loc);
                    }
                }
            });
        }
        return tts;
    }

    public void speak(final String text) {
        if (TextUtils.isEmpty(text)) {
            return;
        }
        getTTSInstance(Locale.CHINESE).speak(text, TextToSpeech.QUEUE_FLUSH, null);
    }

    public int stop() {
        if (tts == null) {
            return TextToSpeech.SUCCESS;
        }
        return tts.stop() == TextToSpeech.SUCCESS ? SUCCESS : ERROR;
    }
}
