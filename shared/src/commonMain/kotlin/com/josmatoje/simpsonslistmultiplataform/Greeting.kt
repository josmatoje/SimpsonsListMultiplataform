package com.josmatoje.simpsonslistmultiplataform
import com.rickclephas.kmp.nativecoroutines.NativeCoroutines
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.flow
import kotlin.random.Random
import kotlin.time.Duration.Companion.seconds


class Greeting {
    private val platform = getPlatform()

    @NativeCoroutines
    fun greet(): Flow<String> = flow {

//        emit (Episode(0,"fecha", "url", "name", "synopsis"))
        emit(if (Random.nextBoolean()) "Hi!" else "Hello!")
        delay(1.seconds)
        emit("Guess what this is! > ${platform.name.reversed()}")
    }
}