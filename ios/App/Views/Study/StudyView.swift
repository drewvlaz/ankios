import AnkiKit
import SwiftUI

struct StudyView: View {
    let deck: DeckNode

    @Environment(AppModel.self) private var model
    @Environment(\.self) private var environment
    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dismiss) private var dismiss
    @AppStorage(CardTextSize.settingsKey) private var cardTextSize = CardTextSize.defaultPercent
    @State private var session: StudySession?
    @State private var audio = AudioPlayer()

    var body: some View {
        VStack(spacing: Spacing.large) {
            if let session, session.currentCard != nil {
                StudyHeader(
                    counts: session.counts,
                    currentQueue: session.currentCard?.queue,
                    progress: session.progress
                )
            }

            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            if let session {
                controls(session)
            }
        }
        .frame(maxWidth: ContentWidth.list)
        .padding(.horizontal, Spacing.large)
        .padding(.vertical, Spacing.small)
        .screenBackground()
        .navigationTitle(deck.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button("Undo", systemImage: "arrow.uturn.backward") {
                    Task { await session?.undo() }
                }
                .disabled(!(session?.canUndo ?? false))

                Menu("Card Actions", systemImage: "ellipsis") {
                    Button("Bury Card", systemImage: "eye.slash") { Task { await session?.bury() } }
                    Button("Suspend Card", systemImage: "pause.circle") { Task { await session?.suspend() } }
                    Button("Replay Audio", systemImage: "speaker.wave.2") { replayAudio() }
                }
                .disabled(session?.currentCard == nil)
            }
        }
        .task {
            guard session == nil, let backend = model.backend else { return }
            let session = StudySession(backend: backend, deckID: deck.id)
            self.session = session
            await session.start()
        }
        .onChange(of: stateKey) { _, _ in autoplay() }
        .onDisappear {
            audio.stop()
            Task { await model.refreshDecks() }
        }
    }

    @ViewBuilder
    private var content: some View {
        if let card = session?.currentCard, let side = session?.visibleSide {
            cardView(card, html: side.html)
        } else {
            switch session?.state {
            case .finished?:
                ContentUnavailableView {
                    Label("Congratulations!", systemImage: "checkmark.circle")
                } description: {
                    Text("You have finished this deck for now.")
                } actions: {
                    Button("Back to Decks") { dismiss() }
                        .buttonStyle(.themed(.outline))
                }
            case let .failed(message)?:
                ContentUnavailableView("Something went wrong", systemImage: "exclamationmark.triangle", description: Text(message))
            default:
                ProgressView()
            }
        }
    }

    private func cardView(_ card: ReviewCard, html: String) -> some View {
        CardWebView(
            html: CardHTML.document(
                body: html,
                css: card.css,
                ordinal: card.ordinal,
                nightMode: colorScheme == .dark,
                textColor: theme.palette(for: colorScheme).textPrimary.resolve(in: environment).cssHex,
                textSizePercent: cardTextSize,
                mediaBaseURL: MediaSchemeHandler.baseURL
            ),
            mediaFolder: model.paths.mediaFolder,
            onPlay: { side, index in play(card: card, side: side, index: index) }
        )
        .cardSurface()
    }

    @ViewBuilder
    private func controls(_ session: StudySession) -> some View {
        switch session.state {
        case .question:
            Button {
                session.revealAnswer()
            } label: {
                Text("Show Answer").frame(maxWidth: .infinity)
            }
            .buttonStyle(.themed(.primary))
        case let .answer(card):
            RatingButtons(intervalLabels: card.intervalLabels) { rating in
                Task { await session.answer(rating) }
            }
        default:
            EmptyView()
        }
    }

    // MARK: - Audio

    /// Changes whenever a different side/card is shown.
    private var stateKey: String {
        switch session?.state {
        case let .question(card)?: "q\(card.id)"
        case let .answer(card)?: "a\(card.id)"
        default: ""
        }
    }

    private func autoplay() {
        audio.stop()
        switch session?.state {
        case let .question(card)?: audio.play(card.question.avTags, mediaFolder: model.paths.mediaFolder)
        case let .answer(card)?: audio.play(card.answer.avTags, mediaFolder: model.paths.mediaFolder)
        default: break
        }
    }

    private func replayAudio() { autoplay() }

    private func play(card: ReviewCard, side: String, index: Int) {
        let tags = side == "q" ? card.question.avTags : card.answer.avTags
        guard tags.indices.contains(index) else { return }
        audio.play([tags[index]], mediaFolder: model.paths.mediaFolder)
    }
}
