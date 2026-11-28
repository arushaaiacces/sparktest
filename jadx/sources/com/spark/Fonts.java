package com.spark;

import android.content.Context;
import android.graphics.Typeface;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.core.content.res.ResourcesCompat;

/* JADX INFO: loaded from: classes.dex */
public final class Fonts {
    private static Typeface bold;
    private static Typeface regular;

    private Fonts() {
    }

    public static Typeface regular(Context context) {
        if (regular == null) {
            try {
                regular = ResourcesCompat.getFont(context, R.font.sparkregular);
            } catch (Exception unused) {
            }
        }
        return regular;
    }

    public static Typeface bold(Context context) {
        if (bold == null) {
            try {
                bold = ResourcesCompat.getFont(context, R.font.sparkbold);
            } catch (Exception unused) {
            }
        }
        return bold;
    }

    public static void apply(View view) {
        if (view == null) {
            return;
        }
        applyInternal(view, regular(view.getContext()), bold(view.getContext()));
    }

    private static void applyInternal(View view, Typeface typeface, Typeface typeface2) {
        if (view instanceof TextView) {
            TextView textView = (TextView) view;
            Typeface typeface3 = textView.getTypeface();
            if (typeface3 != null && typeface3.isBold()) {
                typeface = typeface2;
            }
            if (typeface != null) {
                textView.setTypeface(typeface);
                return;
            }
            return;
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                applyInternal(viewGroup.getChildAt(i), typeface, typeface2);
            }
        }
    }
}
