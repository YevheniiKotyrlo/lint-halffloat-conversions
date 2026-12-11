package repro

import android.os.Build
import android.util.Half
import androidx.annotation.RequiresApi

@RequiresApi(Build.VERSION_CODES.O)
fun samples(halves: ShortArray): FloatArray = FloatArray(halves.size) { index -> Half.toFloat(halves[index]) }

@RequiresApi(Build.VERSION_CODES.O)
fun halves(samples: FloatArray): ShortArray = ShortArray(samples.size) { index -> Half.toHalf(samples[index]) }
