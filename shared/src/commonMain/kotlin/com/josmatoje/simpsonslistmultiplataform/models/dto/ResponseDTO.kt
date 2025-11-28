package com.josmatoje.simpsonslistmultiplataform.models.dto

import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable

@Serializable
data class ResponseDTO(
    @SerialName("count")
    val count: Int,
    @SerialName("next")
    val nextUrl: String?,
    @SerialName("prev")
    val prevUrl: String?,
    @SerialName("pages")
    val pages: Int,
    @SerialName("results")
    val episodes: List<EpisodeDTO>
)
