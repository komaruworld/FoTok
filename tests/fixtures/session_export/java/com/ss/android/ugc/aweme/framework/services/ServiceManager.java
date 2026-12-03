package com.ss.android.ugc.aweme.framework.services;

import com.ss.android.ugc.aweme.IAccountService;

public final class ServiceManager {
  public static IAccountService account;

  public static ServiceManager get() {
    return new ServiceManager();
  }

  public Object getService(Class<?> type) {
    return account;
  }
}
