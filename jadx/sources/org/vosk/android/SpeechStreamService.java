package org.vosk.android;

import android.os.Handler;
import android.os.Looper;
import java.io.IOException;
import java.io.InputStream;
import org.vosk.Recognizer;

/* JADX INFO: loaded from: classes3.dex */
public class SpeechStreamService {
    private static final float BUFFER_SIZE_SECONDS = 0.2f;
    private final int bufferSize;
    private final InputStream inputStream;
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final Recognizer recognizer;
    private Thread recognizerThread;
    private final int sampleRate;

    public SpeechStreamService(Recognizer recognizer, InputStream inputStream, float f) {
        this.recognizer = recognizer;
        int i = (int) f;
        this.sampleRate = i;
        this.inputStream = inputStream;
        this.bufferSize = Math.round(i * 0.2f * 2.0f);
    }

    public boolean start(RecognitionListener recognitionListener) {
        if (this.recognizerThread != null) {
            return false;
        }
        RecognizerThread recognizerThread = new RecognizerThread(this, recognitionListener);
        this.recognizerThread = recognizerThread;
        recognizerThread.start();
        return true;
    }

    public boolean start(RecognitionListener recognitionListener, int i) {
        if (this.recognizerThread != null) {
            return false;
        }
        RecognizerThread recognizerThread = new RecognizerThread(recognitionListener, i);
        this.recognizerThread = recognizerThread;
        recognizerThread.start();
        return true;
    }

    public boolean stop() {
        Thread thread = this.recognizerThread;
        if (thread == null) {
            return false;
        }
        try {
            thread.interrupt();
            this.recognizerThread.join();
        } catch (InterruptedException unused) {
            Thread.currentThread().interrupt();
        }
        this.recognizerThread = null;
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class RecognizerThread extends Thread {
        private static final int NO_TIMEOUT = -1;
        RecognitionListener listener;
        private int remainingSamples;
        private final int timeoutSamples;

        public RecognizerThread(RecognitionListener recognitionListener, int i) {
            this.listener = recognitionListener;
            if (i != -1) {
                this.timeoutSamples = (i * SpeechStreamService.this.sampleRate) / 1000;
            } else {
                this.timeoutSamples = -1;
            }
            this.remainingSamples = this.timeoutSamples;
        }

        public RecognizerThread(SpeechStreamService speechStreamService, RecognitionListener recognitionListener) {
            this(recognitionListener, -1);
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            int i = SpeechStreamService.this.bufferSize;
            byte[] bArr = new byte[i];
            while (!interrupted() && (this.timeoutSamples == -1 || this.remainingSamples > 0)) {
                try {
                    int i2 = SpeechStreamService.this.inputStream.read(bArr, 0, i);
                    if (i2 < 0) {
                        break;
                    }
                    if (SpeechStreamService.this.recognizer.acceptWaveForm(bArr, i2)) {
                        final String result = SpeechStreamService.this.recognizer.getResult();
                        SpeechStreamService.this.mainHandler.post(new Runnable() { // from class: org.vosk.android.SpeechStreamService$RecognizerThread$$ExternalSyntheticLambda0
                            @Override // java.lang.Runnable
                            public final void run() {
                                this.f$0.m۲۲۴۴x838e53c6(result);
                            }
                        });
                    } else {
                        final String partialResult = SpeechStreamService.this.recognizer.getPartialResult();
                        SpeechStreamService.this.mainHandler.post(new Runnable() { // from class: org.vosk.android.SpeechStreamService$RecognizerThread$$ExternalSyntheticLambda1
                            @Override // java.lang.Runnable
                            public final void run() {
                                this.f$0.m۲۲۴۵xace2a907(partialResult);
                            }
                        });
                    }
                    if (this.timeoutSamples != -1) {
                        this.remainingSamples -= i2;
                    }
                } catch (IOException e) {
                    SpeechStreamService.this.mainHandler.post(new Runnable() { // from class: org.vosk.android.SpeechStreamService$RecognizerThread$$ExternalSyntheticLambda2
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m۲۲۴۶xd636fe48(e);
                        }
                    });
                }
            }
            if (this.timeoutSamples == -1 || this.remainingSamples > 0) {
                final String finalResult = SpeechStreamService.this.recognizer.getFinalResult();
                SpeechStreamService.this.mainHandler.post(new Runnable() { // from class: org.vosk.android.SpeechStreamService$RecognizerThread$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m۲۲۴۸x28dfa8ca(finalResult);
                    }
                });
            } else {
                SpeechStreamService.this.mainHandler.post(new Runnable() { // from class: org.vosk.android.SpeechStreamService$RecognizerThread$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m۲۲۴۷xff8b5389();
                    }
                });
            }
        }

        /* JADX INFO: renamed from: lambda$run$0$org-vosk-android-SpeechStreamService$RecognizerThread, reason: not valid java name */
        /* synthetic */ void m۲۲۴۴x838e53c6(String str) {
            this.listener.onResult(str);
        }

        /* JADX INFO: renamed from: lambda$run$1$org-vosk-android-SpeechStreamService$RecognizerThread, reason: not valid java name */
        /* synthetic */ void m۲۲۴۵xace2a907(String str) {
            this.listener.onPartialResult(str);
        }

        /* JADX INFO: renamed from: lambda$run$2$org-vosk-android-SpeechStreamService$RecognizerThread, reason: not valid java name */
        /* synthetic */ void m۲۲۴۶xd636fe48(IOException iOException) {
            this.listener.onError(iOException);
        }

        /* JADX INFO: renamed from: lambda$run$3$org-vosk-android-SpeechStreamService$RecognizerThread, reason: not valid java name */
        /* synthetic */ void m۲۲۴۷xff8b5389() {
            this.listener.onTimeout();
        }

        /* JADX INFO: renamed from: lambda$run$4$org-vosk-android-SpeechStreamService$RecognizerThread, reason: not valid java name */
        /* synthetic */ void m۲۲۴۸x28dfa8ca(String str) {
            this.listener.onFinalResult(str);
        }
    }
}
