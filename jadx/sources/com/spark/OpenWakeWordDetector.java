package com.spark;

import ai.onnxruntime.OnnxTensor;
import ai.onnxruntime.OrtEnvironment;
import ai.onnxruntime.OrtSession;
import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Array;
import java.nio.FloatBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class OpenWakeWordDetector {
    private static final int CLASSIFIER_FRAMES = 16;
    private static final int EMB_DIM = 96;
    private static final int FEAT_MAX = 120;
    private static final int MEL_BINS = 32;
    private static final int MEL_CONTEXT = 480;
    private static final int MEL_MAX = 970;
    private static final int MEL_WINDOW = 76;
    public static final String PROFILE_FILE = "owner_voice.dat";
    private static final int RAW_TAIL = 1760;
    private static final int STEP = 1280;
    private final Context context;
    private String embIn;
    private OrtSession embSession;
    private OrtEnvironment env;
    private final Listener listener;
    private String melIn;
    private OrtSession melSession;
    private final float threshold;
    private final String wakeAsset;
    private String wwIn;
    private OrtSession wwSession;
    private short[] rawTail = new short[0];
    private final short[] pending = new short[5120];
    private int pendingCount = 0;
    private final ArrayList<float[]> melBuffer = new ArrayList<>();
    private final ArrayList<float[]> featBuffer = new ArrayList<>();
    private long cooldownUntil = 0;
    private volatile boolean ready = false;
    private boolean captureMode = false;
    private volatile float[] lastWakeEmbedding = null;

    public interface Listener {
        void onWake();
    }

    public OpenWakeWordDetector(Context context, String str, float f, Listener listener) {
        this.context = context.getApplicationContext();
        this.wakeAsset = str;
        this.threshold = f;
        this.listener = listener;
    }

    public boolean init() {
        try {
            this.env = OrtEnvironment.getEnvironment();
            OrtSession.SessionOptions sessionOptions = new OrtSession.SessionOptions();
            sessionOptions.setIntraOpNumThreads(1);
            this.melSession = this.env.createSession(readAsset("oww/melspectrogram.onnx"), sessionOptions);
            this.embSession = this.env.createSession(readAsset("oww/embedding_model.onnx"), sessionOptions);
            this.wwSession = this.env.createSession(readAsset("oww/" + this.wakeAsset), sessionOptions);
            this.melIn = this.melSession.getInputNames().iterator().next();
            this.embIn = this.embSession.getInputNames().iterator().next();
            this.wwIn = this.wwSession.getInputNames().iterator().next();
            this.ready = true;
            return true;
        } catch (Throwable th) {
            th.printStackTrace();
            this.ready = false;
            return false;
        }
    }

    public boolean isReady() {
        return this.ready;
    }

    private byte[] readAsset(String str) throws Exception {
        InputStream inputStreamOpen = this.context.getAssets().open(str);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[8192];
            while (true) {
                int i = inputStreamOpen.read(bArr);
                if (i == -1) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, i);
            }
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            if (inputStreamOpen != null) {
                inputStreamOpen.close();
            }
            return byteArray;
        } catch (Throwable th) {
            if (inputStreamOpen != null) {
                try {
                    inputStreamOpen.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    public void feed(short[] sArr, int i) {
        if (this.ready) {
            int i2 = 0;
            while (i2 < i) {
                int iMin = Math.min(5120 - this.pendingCount, i - i2);
                System.arraycopy(sArr, i2, this.pending, this.pendingCount, iMin);
                this.pendingCount += iMin;
                i2 += iMin;
                while (this.pendingCount >= STEP) {
                    short[] sArr2 = new short[STEP];
                    System.arraycopy(this.pending, 0, sArr2, 0, STEP);
                    short[] sArr3 = this.pending;
                    System.arraycopy(sArr3, STEP, sArr3, 0, this.pendingCount - STEP);
                    this.pendingCount -= STEP;
                    try {
                        processStep(sArr2);
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
            }
        }
    }

    private void processStep(short[] sArr) throws Exception {
        int iMin = Math.min(RAW_TAIL, this.rawTail.length + STEP);
        short[] sArr2 = new short[iMin];
        int i = iMin - STEP;
        if (i > 0) {
            short[] sArr3 = this.rawTail;
            System.arraycopy(sArr3, sArr3.length - i, sArr2, 0, i);
        }
        System.arraycopy(sArr, 0, sArr2, Math.max(0, i), STEP);
        this.rawTail = sArr2;
        float[] fArr = new float[sArr2.length];
        int i2 = 0;
        while (true) {
            short[] sArr4 = this.rawTail;
            if (i2 >= sArr4.length) {
                break;
            }
            fArr[i2] = sArr4[i2];
            i2++;
        }
        appendMel(runMel(fArr));
        if (this.melBuffer.size() < 76) {
            return;
        }
        this.featBuffer.add(runEmbedding());
        if (this.featBuffer.size() > FEAT_MAX) {
            ArrayList<float[]> arrayList = this.featBuffer;
            arrayList.subList(0, arrayList.size() - FEAT_MAX).clear();
        }
        if (!this.captureMode && this.featBuffer.size() >= 16 && runWakeword() >= this.threshold && System.currentTimeMillis() >= this.cooldownUntil) {
            this.cooldownUntil = System.currentTimeMillis() + 2500;
            this.lastWakeEmbedding = meanOfLast(this.featBuffer, 16);
            this.melBuffer.clear();
            this.featBuffer.clear();
            this.rawTail = new short[0];
            Listener listener = this.listener;
            if (listener != null) {
                listener.onWake();
            }
        }
    }

    public float[] getLastWakeEmbedding() {
        return this.lastWakeEmbedding;
    }

    public float[] computeMeanEmbedding(short[] sArr) {
        if (!this.ready) {
            return null;
        }
        reset();
        this.captureMode = true;
        try {
            feed(sArr, sArr.length);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        this.captureMode = false;
        float[] fArrMeanOf = meanOf(this.featBuffer);
        reset();
        return fArrMeanOf;
    }

    private float[] meanOf(ArrayList<float[]> arrayList) {
        int i;
        if (arrayList == null || arrayList.isEmpty()) {
            return null;
        }
        float[] fArr = new float[EMB_DIM];
        Iterator<float[]> it = arrayList.iterator();
        while (true) {
            i = 0;
            if (!it.hasNext()) {
                break;
            }
            float[] next = it.next();
            while (i < EMB_DIM) {
                fArr[i] = fArr[i] + next[i];
                i++;
            }
        }
        while (i < EMB_DIM) {
            fArr[i] = fArr[i] / arrayList.size();
            i++;
        }
        return fArr;
    }

    private float[] meanOfLast(ArrayList<float[]> arrayList, int i) {
        if (arrayList == null || arrayList.isEmpty()) {
            return null;
        }
        int size = arrayList.size() - i;
        float[] fArr = new float[EMB_DIM];
        int i2 = 0;
        for (int iMax = Math.max(0, size); iMax < arrayList.size(); iMax++) {
            float[] fArr2 = arrayList.get(iMax);
            for (int i3 = 0; i3 < EMB_DIM; i3++) {
                fArr[i3] = fArr[i3] + fArr2[i3];
            }
            i2++;
        }
        if (i2 == 0) {
            return null;
        }
        for (int i4 = 0; i4 < EMB_DIM; i4++) {
            fArr[i4] = fArr[i4] / i2;
        }
        return fArr;
    }

    public static float cosine(float[] fArr, float[] fArr2) {
        if (fArr != null && fArr2 != null && fArr.length == fArr2.length) {
            double d = 0.0d;
            double d2 = 0.0d;
            double d3 = 0.0d;
            for (int i = 0; i < fArr.length; i++) {
                float f = fArr[i];
                float f2 = fArr2[i];
                d2 += (double) (f * f2);
                d += (double) (f * f);
                d3 += (double) (f2 * f2);
            }
            if (d != 0.0d && d3 != 0.0d) {
                return (float) (d2 / (Math.sqrt(d) * Math.sqrt(d3)));
            }
        }
        return -1.0f;
    }

    public static void saveProfile(Context context, float[] fArr, float f) throws Exception {
        DataOutputStream dataOutputStream = new DataOutputStream(new FileOutputStream(new File(context.getFilesDir(), PROFILE_FILE)));
        try {
            dataOutputStream.writeFloat(f);
            dataOutputStream.writeInt(fArr.length);
            for (float f2 : fArr) {
                dataOutputStream.writeFloat(f2);
            }
            dataOutputStream.close();
        } catch (Throwable th) {
            try {
                dataOutputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static float[] loadProfile(Context context) {
        File file = new File(context.getFilesDir(), PROFILE_FILE);
        if (!file.exists()) {
            return null;
        }
        try {
            DataInputStream dataInputStream = new DataInputStream(new FileInputStream(file));
            try {
                dataInputStream.readFloat();
                int i = dataInputStream.readInt();
                float[] fArr = new float[i];
                for (int i2 = 0; i2 < i; i2++) {
                    fArr[i2] = dataInputStream.readFloat();
                }
                dataInputStream.close();
                return fArr;
            } catch (Throwable th) {
                try {
                    dataInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Exception unused) {
            return null;
        }
    }

    public static float loadProfileThreshold(Context context, float f) {
        File file = new File(context.getFilesDir(), PROFILE_FILE);
        if (!file.exists()) {
            return f;
        }
        try {
            DataInputStream dataInputStream = new DataInputStream(new FileInputStream(file));
            try {
                float f2 = dataInputStream.readFloat();
                dataInputStream.close();
                return f2;
            } catch (Throwable th) {
                try {
                    dataInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Exception unused) {
            return f;
        }
    }

    private float[][] runMel(float[] fArr) throws Exception {
        OnnxTensor onnxTensorCreateTensor = OnnxTensor.createTensor(this.env, FloatBuffer.wrap(fArr), new long[]{1, fArr.length});
        try {
            OrtSession.Result resultRun = this.melSession.run(Collections.singletonMap(this.melIn, onnxTensorCreateTensor));
            try {
                FloatBuffer floatBuffer = ((OnnxTensor) resultRun.get(0)).getFloatBuffer();
                int iRemaining = floatBuffer.remaining() / 32;
                float[][] fArr2 = (float[][]) Array.newInstance((Class<?>) Float.TYPE, iRemaining, 32);
                for (int i = 0; i < iRemaining; i++) {
                    for (int i2 = 0; i2 < 32; i2++) {
                        fArr2[i][i2] = (floatBuffer.get((i * 32) + i2) / 10.0f) + 2.0f;
                    }
                }
                if (resultRun != null) {
                    resultRun.close();
                }
                if (onnxTensorCreateTensor != null) {
                    onnxTensorCreateTensor.close();
                }
                return fArr2;
            } catch (Throwable th) {
                if (resultRun != null) {
                    try {
                        resultRun.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (onnxTensorCreateTensor != null) {
                try {
                    onnxTensorCreateTensor.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    private void appendMel(float[][] fArr) {
        Collections.addAll(this.melBuffer, fArr);
        if (this.melBuffer.size() > MEL_MAX) {
            ArrayList<float[]> arrayList = this.melBuffer;
            arrayList.subList(0, arrayList.size() - MEL_MAX).clear();
        }
    }

    private float[] runEmbedding() throws Exception {
        int size = this.melBuffer.size() - 76;
        float[] fArr = new float[2432];
        for (int i = 0; i < 76; i++) {
            System.arraycopy(this.melBuffer.get(size + i), 0, fArr, i * 32, 32);
        }
        OnnxTensor onnxTensorCreateTensor = OnnxTensor.createTensor(this.env, FloatBuffer.wrap(fArr), new long[]{1, 76, 32, 1});
        try {
            OrtSession.Result resultRun = this.embSession.run(Collections.singletonMap(this.embIn, onnxTensorCreateTensor));
            try {
                FloatBuffer floatBuffer = ((OnnxTensor) resultRun.get(0)).getFloatBuffer();
                float[] fArr2 = new float[EMB_DIM];
                for (int i2 = 0; i2 < EMB_DIM; i2++) {
                    fArr2[i2] = floatBuffer.get(i2);
                }
                if (resultRun != null) {
                    resultRun.close();
                }
                if (onnxTensorCreateTensor != null) {
                    onnxTensorCreateTensor.close();
                }
                return fArr2;
            } catch (Throwable th) {
                if (resultRun != null) {
                    try {
                        resultRun.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (onnxTensorCreateTensor != null) {
                try {
                    onnxTensorCreateTensor.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    private float runWakeword() throws Exception {
        int size = this.featBuffer.size() - 16;
        float[] fArr = new float[1536];
        for (int i = 0; i < 16; i++) {
            System.arraycopy(this.featBuffer.get(size + i), 0, fArr, i * EMB_DIM, EMB_DIM);
        }
        OnnxTensor onnxTensorCreateTensor = OnnxTensor.createTensor(this.env, FloatBuffer.wrap(fArr), new long[]{1, 16, 96});
        try {
            OrtSession.Result resultRun = this.wwSession.run(Collections.singletonMap(this.wwIn, onnxTensorCreateTensor));
            try {
                float f = ((OnnxTensor) resultRun.get(0)).getFloatBuffer().get(0);
                if (resultRun != null) {
                    resultRun.close();
                }
                if (onnxTensorCreateTensor != null) {
                    onnxTensorCreateTensor.close();
                }
                return f;
            } catch (Throwable th) {
                if (resultRun != null) {
                    try {
                        resultRun.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (onnxTensorCreateTensor != null) {
                try {
                    onnxTensorCreateTensor.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    public void reset() {
        this.melBuffer.clear();
        this.featBuffer.clear();
        this.rawTail = new short[0];
        this.pendingCount = 0;
    }

    public void close() {
        this.ready = false;
        try {
            OrtSession ortSession = this.melSession;
            if (ortSession != null) {
                ortSession.close();
            }
        } catch (Exception unused) {
        }
        try {
            OrtSession ortSession2 = this.embSession;
            if (ortSession2 != null) {
                ortSession2.close();
            }
        } catch (Exception unused2) {
        }
        try {
            OrtSession ortSession3 = this.wwSession;
            if (ortSession3 != null) {
                ortSession3.close();
            }
        } catch (Exception unused3) {
        }
    }
}
