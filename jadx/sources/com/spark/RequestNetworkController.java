package com.spark;

import com.google.gson.Gson;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import okhttp3.Call;
import okhttp3.Callback;
import okhttp3.FormBody;
import okhttp3.Headers;
import okhttp3.HttpUrl;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;

/* JADX INFO: loaded from: classes.dex */
public class RequestNetworkController {
    public static final String DELETE = "DELETE";
    public static final String GET = "GET";
    public static final String POST = "POST";
    public static final String PUT = "PUT";
    private static final int READ_TIMEOUT = 25000;
    public static final int REQUEST_BODY = 1;
    public static final int REQUEST_PARAM = 0;
    private static final int SOCKET_TIMEOUT = 15000;
    private static RequestNetworkController mInstance;
    protected OkHttpClient client;

    public static synchronized RequestNetworkController getInstance() {
        if (mInstance == null) {
            mInstance = new RequestNetworkController();
        }
        return mInstance;
    }

    private OkHttpClient getClient() {
        if (this.client == null) {
            this.client = new OkHttpClient.Builder().connectTimeout(15000L, TimeUnit.MILLISECONDS).readTimeout(25000L, TimeUnit.MILLISECONDS).writeTimeout(25000L, TimeUnit.MILLISECONDS).retryOnConnectionFailure(true).build();
        }
        return this.client;
    }

    public void execute(final RequestNetwork requestNetwork, String str, String str2, final String str3, final RequestNetwork.RequestListener requestListener) {
        Request.Builder builder = new Request.Builder();
        Headers.Builder builder2 = new Headers.Builder();
        if (requestNetwork.getHeaders().size() > 0) {
            for (Map.Entry<String, Object> entry : requestNetwork.getHeaders().entrySet()) {
                builder2.add(entry.getKey(), String.valueOf(entry.getValue()));
            }
        }
        try {
            if (requestNetwork.getRequestType() == 0) {
                if (str.equals(GET)) {
                    try {
                        HttpUrl.Builder builderNewBuilder = HttpUrl.parse(str2).newBuilder();
                        if (requestNetwork.getParams().size() > 0) {
                            for (Map.Entry<String, Object> entry2 : requestNetwork.getParams().entrySet()) {
                                builderNewBuilder.addQueryParameter(entry2.getKey(), String.valueOf(entry2.getValue()));
                            }
                        }
                        builder.url(builderNewBuilder.build()).headers(builder2.build()).get();
                    } catch (NullPointerException unused) {
                        throw new NullPointerException("unexpected url: " + str2);
                    }
                } else {
                    FormBody.Builder builder3 = new FormBody.Builder();
                    if (requestNetwork.getParams().size() > 0) {
                        for (Map.Entry<String, Object> entry3 : requestNetwork.getParams().entrySet()) {
                            builder3.add(entry3.getKey(), String.valueOf(entry3.getValue()));
                        }
                    }
                    builder.url(str2).headers(builder2.build()).method(str, builder3.build());
                }
            } else {
                RequestBody requestBodyCreate = RequestBody.create(MediaType.parse("application/json"), new Gson().toJson(requestNetwork.getParams()));
                if (str.equals(GET)) {
                    builder.url(str2).headers(builder2.build()).get();
                } else {
                    builder.url(str2).headers(builder2.build()).method(str, requestBodyCreate);
                }
            }
            getClient().newCall(builder.build()).enqueue(new Callback() { // from class: com.spark.RequestNetworkController.1
                @Override // okhttp3.Callback
                public void onFailure(Call call, final IOException iOException) {
                    requestNetwork.getActivity().runOnUiThread(new Runnable() { // from class: com.spark.RequestNetworkController.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            requestListener.onErrorResponse(str3, iOException.getMessage());
                        }
                    });
                }

                @Override // okhttp3.Callback
                public void onResponse(Call call, final Response response) throws IOException {
                    final String strTrim = response.body().string().trim();
                    requestNetwork.getActivity().runOnUiThread(new Runnable() { // from class: com.spark.RequestNetworkController.1.2
                        @Override // java.lang.Runnable
                        public void run() {
                            Headers headers = response.headers();
                            HashMap<String, Object> map = new HashMap<>();
                            for (String str4 : headers.names()) {
                                map.put(str4, headers.get(str4) != null ? headers.get(str4) : "null");
                            }
                            requestListener.onResponse(str3, strTrim, map);
                        }
                    });
                }
            });
        } catch (Exception e) {
            requestListener.onErrorResponse(str3, e.getMessage());
        }
    }
}
