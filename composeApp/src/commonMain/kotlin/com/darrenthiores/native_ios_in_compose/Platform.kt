package com.darrenthiores.native_ios_in_compose

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform