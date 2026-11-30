import NommoKit

/// What the Sound tab's picker offers: the speaker's own presets, plus Cinematic, which is a curve of ours.
///
/// This is kept apart from `EQPreset` on purpose. That enum's raw value is the byte sent to the speaker in `08/02`,
/// and Cinematic has no byte: it is written through the Custom preset.
enum SoundMode: CaseIterable, Hashable {
    case game, music, movie, cinematic, custom

    init(_ preset: EQPreset) {
        switch preset {
        case .game: self = .game
        case .music: self = .music
        case .movie: self = .movie
        case .custom: self = .custom
        }
    }

    var title: String {
        switch self {
        case .game: EQPreset.game.title
        case .music: EQPreset.music.title
        case .movie: EQPreset.movie.title
        case .cinematic: Cinematic.title
        case .custom: EQPreset.custom.title
        }
    }

    /// The speaker preset to select, or nil for Cinematic.
    var preset: EQPreset? {
        switch self {
        case .game: .game
        case .music: .music
        case .movie: .movie
        case .cinematic: nil
        case .custom: .custom
        }
    }
}

/// A curve of ours that the speaker's band registers can hold in place of the user's own Custom curve.
enum HeldCurve: Equatable {
    /// A music style chosen under Music; which one is `Settings.musicGenre`.
    case musicGenre
    case cinematic
}
