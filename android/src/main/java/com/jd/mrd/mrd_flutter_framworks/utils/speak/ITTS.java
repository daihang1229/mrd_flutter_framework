package com.jd.mrd.mrd_flutter_framworks.utils.speak;

public interface ITTS {
    /**
     * 操作失败
     */
    int ERROR = -1;
    /**
     * 操作成功
     */
    int SUCCESS = 0;

    /**
     * 文本转语音
     *
     * @param text
     */
    void speak(final String text);

    /**
     * 停止播放语音 <br />
     *
     * @return {@link #ERROR} {@link #SUCCESS}
     */
    int stop();

}
