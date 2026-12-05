package dev.fotok.bridge;

import android.app.job.JobParameters;
import android.app.job.JobService;
import java.util.IdentityHashMap;
import java.util.Map;
import java.util.concurrent.Future;

/** Runs periodic OTA checks using Android's network and power constraints. */
public final class FoTokUpdatesJob extends JobService {
  private final Map<JobParameters, Future<?>> checks = new IdentityHashMap<>();

  @Override
  public boolean onStartJob(JobParameters parameters) {
    Future<?> check = FoTokUpdates.checkInBackground(this, () -> {
      if (checks.remove(parameters) != null) {
        jobFinished(parameters, false);
      }
    });
    checks.put(parameters, check);
    return true;
  }

  @Override
  public boolean onStopJob(JobParameters parameters) {
    Future<?> check = checks.remove(parameters);
    if (check != null) {
      check.cancel(true);
    }
    return true;
  }

  @Override
  public void onDestroy() {
    for (Future<?> check : checks.values()) {
      check.cancel(true);
    }
    checks.clear();
    super.onDestroy();
  }
}
