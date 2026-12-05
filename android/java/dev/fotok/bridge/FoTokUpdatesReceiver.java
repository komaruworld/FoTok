package dev.fotok.bridge;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/** Receives notification actions and responses from the Android package installer. */
public final class FoTokUpdatesReceiver extends BroadcastReceiver {
  @Override
  public void onReceive(Context context, Intent intent) {
    if (FoTokUpdates.ACTION_SKIP.equals(intent.getAction())) {
      FoTokUpdates.skip(
          context, intent.getStringExtra(FoTokUpdates.EXTRA_CHANNEL),
          intent.getStringExtra(FoTokUpdates.EXTRA_ID));
    } else if (FoTokUpdates.ACTION_INSTALL_RESULT.equals(intent.getAction())) {
      FoTokUpdates.onInstallResult(context, intent);
    }
  }
}
