package com.brewlog.app.domain

/**
 * The roasters of the beans you already have, for the Roaster field of a new bean: a dropdown of all of them and,
 * while you type, the ones whose name contains what you typed (names starting with it first). Same as iOS.
 */
object RoasterSuggestions {
    /** Each roaster once (spelling of its first entry), the most used first, then by name. */
    fun all(roasters: List<String>): List<String> {
        val counts = LinkedHashMap<String, Pair<String, Int>>()
        for (raw in roasters) {
            val name = raw.trim()
            if (name.isEmpty()) continue
            val key = name.lowercase()
            val current = counts[key]
            counts[key] = (current?.first ?: name) to ((current?.second ?: 0) + 1)
        }
        return counts.values
            .sortedWith(compareByDescending<Pair<String, Int>> { it.second }.thenBy { it.first.lowercase() })
            .map { it.first }
    }

    /** The known roasters matching what was typed; nothing to suggest when it already is one of them exactly. */
    fun matching(known: List<String>, query: String, limit: Int = 6): List<String> {
        val q = query.trim().lowercase()
        if (q.isEmpty()) return known.take(limit)
        if (known.any { it.lowercase() == q }) return emptyList()
        val hits = known.filter { it.lowercase().contains(q) }
        val (prefix, rest) = hits.partition { it.lowercase().startsWith(q) }
        return (prefix + rest).take(limit)
    }
}
