package com.josmatoje.simpsonslistmultiplataform.repository

import com.josmatoje.simpsonslistmultiplataform.models.dto.EpisodeDTO
import com.josmatoje.simpsonslistmultiplataform.models.dto.ResponseDTO
import io.ktor.client.HttpClient
import io.ktor.client.call.body
import io.ktor.client.plugins.contentnegotiation.ContentNegotiation
import io.ktor.client.request.get
import io.ktor.serialization.kotlinx.json.json
import kotlinx.serialization.json.Json

class RepositoryEpisode {

    private val httpClient = HttpClient {
        install(ContentNegotiation) {
            json(Json {
                prettyPrint = true
                isLenient = true
                ignoreUnknownKeys = true
            })
        }
    }

    suspend fun getEpisodes(page: Int = 1): List<EpisodeDTO> {
        val episodes: List<EpisodeDTO> = (httpClient.get("https://thesimpsonsapi.com/api/episodes?page=$page").body() as ResponseDTO).episodes
        return episodes
    }
}