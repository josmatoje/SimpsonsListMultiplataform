package com.josmatoje.simpsonslistmultiplataform.useCase

import com.josmatoje.simpsonslistmultiplataform.models.bo.EpisodeBO
import com.josmatoje.simpsonslistmultiplataform.models.dto.EpisodeDTO
import com.josmatoje.simpsonslistmultiplataform.repository.RepositoryEpisode
import com.rickclephas.kmp.nativecoroutines.NativeCoroutines
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.flow
import kotlinx.datetime.LocalDate
import kotlinx.datetime.number


class UseCaseEpisode {
    private val repository = RepositoryEpisode()

    @NativeCoroutines
    fun getEpisodesFrom(page: Int = 1): Flow<EpisodeBO> = flow {
        val episodes = repository.getEpisodes(page)
        for (episode in episodes) {
            var date: LocalDate? = null
            if (episode.airdate.isNotEmpty()) {
                try {
                    date = LocalDate.parse(episode.airdate)
                } catch(e: Exception) { }
            }
            val episodeBO = EpisodeBO(
                episode.id,
                date,
                "https://cdn.thesimpsonsapi.com/500${episode.imagePath}",
                episode.name,
                episode.synopsis)
            emit(episodeBO)
        }
    }
}