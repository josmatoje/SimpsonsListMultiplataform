package com.josmatoje.simpsonslistmultiplataform

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform