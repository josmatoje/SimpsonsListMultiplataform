package com.josmatoje.simpsonslistmultiplataform.models.bo

import kotlinx.datetime.LocalDate


data class EpisodeBO(
    val id: Int,
    val airdate: LocalDate?,
    val imagePath: String,
    val name: String,
    val synopsis: String
)

