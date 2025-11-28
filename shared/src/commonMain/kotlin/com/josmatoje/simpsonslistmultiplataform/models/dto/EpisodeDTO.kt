package com.josmatoje.simpsonslistmultiplataform.models.dto

import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable

@Serializable
data class EpisodeDTO (
    @SerialName("id")
    val id: Int,
    @SerialName("airdate")
    val airdate: String,
    @SerialName("image_path")
    val imagePath: String,
    @SerialName("name")
    val name: String,
    @SerialName("synopsis")
    val synopsis: String
)