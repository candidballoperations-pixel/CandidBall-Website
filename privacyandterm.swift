import Foundation

/// The privacy policy and the terms of service, shown in the app from the paywall. A paragraph that starts with "• " is a
/// bullet point.
///
/// The same text is published on the web at `webURL` (the pages are generated into `docs/web/candidball/`); App Store
/// Connect is given those addresses. Change the text here, run `scripts/legal-pages.py`, and re-upload both pages.
/// Have the wording checked before release.
nonisolated enum ProLegalModel: String, Identifiable, Sendable {
    case privacy, terms

    var id: String { rawValue }

    var title: String {
        switch self {
        case .privacy: "Privacy policy"
        case .terms: "Terms of service"
        }
    }

    /// Where the same text is published, for App Store Connect and the App Store description.
    var webURL: URL {
        switch self {
        case .privacy: URL(string: "https://www.candidball.com/privacy-policy")!
        case .terms: URL(string: "https://www.candidball.com/terms")!
        }
    }

    /// The last time the text changed.
    static let updated = "15 December 2026"

    /// The text, one paragraph per entry. A paragraph that starts with "## " is a heading.
    var paragraphs: [String] {
        switch self {
        case .privacy:
            [
                "CandidBall is a football quiz you play together on one phone. We built it to collect as little as we can. This policy explains what the app keeps on your phone, what it sends and to whom, why, and the choices you have.",
                "## Who we are",
                "CandidBall is made by Nemibulla Ltd (\"we\", \"us\"), a company registered in England and Wales (company number 15988309). We are the controller of the information described here. Questions about this policy or your information: nemibullastudios@gmaill.com.",
                "## What stays on your phone",
                "These are saved on your phone only. We never receive them, and deleting the app deletes them:",
                "• The squad you set up: the names you type, shirt colours and squad numbers.",
                "• Your settings: haptics, sound, answer checking and Share usage data.",
                "• Each game's Custom rules, and which games' How to play you've seen.",
                "• Small markers the app needs to work: whether you have Pro, when the Pro offer was last shown, how many matches have been played (to space out ads), and whether the ad consent check has run.",
                "Answers are checked against a list of footballers built into the app, so what you type into a game never leaves your phone.",
                "## Usage data (analytics)",
                "To understand which games people play and where the app could be better, CandidBall sends usage data to PostHog, our analytics provider. It is stored on PostHog's servers in the European Union. What is sent:",
                "• Screens opened and buttons tapped, with the time.",
                "• Games picked and played: number of players, the rules, rounds, how long rounds and matches take, when someone taps to answer, and whether each answer scored. When an answer matches the built-in list, the footballer's name is sent; anything else typed is not.",
                "• The Pro offer: when it is shown and closed, the plan picked, whether a purchase or restore went through, free trials started and ended, and the price and currency.",
                "• Settings changes, the result of the ad consent check, and when a full-screen ad was shown.",
                "• When the app is installed, updated, opened and closed, and crash reports.",
                "• Technical details: app version, phone model, iOS version, language, time zone, screen size and connection type.",
                "No location is sent: the app doesn't look up where you are, and your IP address is not stored.",
                "What is never sent: the names you type, your name, email address, Apple Account, contacts, photos, location or advertising identifier. Usage data is linked to a random ID created when the app is first opened. It is not linked to you, we don't build a profile of anyone from it, and we never use it to track you across other companies' apps or websites.",
                "Why: to improve CandidBall and fix problems. This is our legitimate interest. Because children use CandidBall, we've kept it to the minimum that helps with that: anonymous, no profiles, no location, and easy to switch off.",
                "Your choice: switch off Settings ▸ Share usage data at any time, and nothing more is sent from that phone.",
                "How long: usage data is kept for 12 months, then deleted.",
                "## Ads",
                "Without Pro, CandidBall shows ads from Google AdMob. Because children play CandidBall, every ad request asks Google to treat the player as a child. To show and measure ads, Google still receives information such as your IP address, device and app details, and how ads are viewed, as Google's privacy policy (https://policies.google.com/privacy) explains.",
                "• Ads are not personalised and are not based on your activity in other apps.",
                "• The app never asks to track you, and ads don't use your advertising identifier.",
                "• Ads are limited to those rated for general audiences.",
                "• With Pro there are no ads, and the app sends nothing to Google.",
                "Showing non-personalised ads to fund the free version is our legitimate interest.",
                "## Subscriptions",
                "CandidBall Pro is bought through Apple. Apple takes the payment and tells the app only whether Pro is active, which plan it is and whether a free trial applies. We never see your name, email address or payment details. Apple's privacy policy (https://www.apple.com/legal/privacy/) covers the purchase itself.",
                "## Who receives information",
                "• PostHog Inc.: usage data and crash reports, on our behalf, stored in the European Union.",
                "• Google (AdMob): ads, without Pro. Google works worldwide, including in the US.",
                "• Apple: payments and subscriptions. Apple works worldwide, including in the US.",
                "We don't sell your information. Where Google or Apple transfer information outside the UK or EU, they rely on approved safeguards such as the EU-US Data Privacy Framework and its UK extension, or standard contractual clauses.",
                "## Children",
                "CandidBall is made for families and young fans, and children under 13 play it, often with adults. Because the app can't tell who is holding the phone, it treats every player as a child:",
                "• Names typed into a squad stay on the phone.",
                "• Usage data is anonymous, with no profiles and no location.",
                "• Ads are non-personalised, rated for general audiences, and don't use the advertising identifier.",
                "• The app never asks to track anyone.",
                "A parent can switch off Share usage data in Settings, and purchases on a child's account can need a parent's OK through Apple's Ask to Buy. We don't knowingly collect personal information from children. If you think a child's information has reached us, contact us and we'll delete it.",
                "## Your rights",
                "Depending on where you live (including the UK and EU), you can ask to access, correct or delete your information, object to how it's used, or restrict it. Contact nemibullastudios@gmaill.com. Because usage data is tied only to a random ID on your phone, we usually can't tell which data is yours. Switching off Share usage data stops any more being collected, and deleting the app removes the ID.",
                "If you're unhappy with how we've handled your information, you can complain to the UK Information Commissioner's Office (https://ico.org.uk) or your local data protection authority.",
                "## Security",
                "Information sent by the app travels encrypted over HTTPS. Our providers keep it on secured servers.",
                "## Changes",
                "If this policy changes, the new version will be in the app and at https://www.candidball.com/privacy-policy, with a new date. If a change matters, we'll say so in the app."
            ]
        case .terms:
            [
                "These terms are an agreement between you and Nemibulla Ltd (\"we\", \"us\"), a company registered in England and Wales (company number 15988309), for using the CandidBall app and CandidBall Pro. By downloading or using CandidBall, you agree to them. If you don't agree, please don't use the app. If you're under 18, a parent or guardian should read these with you.",
                "## The app",
                "CandidBall is a football quiz played together on one phone. We give you a personal, non-transferable licence to use it on Apple devices you own or control, under these terms and Apple's Licensed Application End User License Agreement (https://www.apple.com/legal/internet-services/itunes/dev/stdeula/). Where they differ, these terms apply.",
                "You agree not to copy, change, reverse engineer, resell or redistribute the app or its content, including its footballer list, except where the law allows it.",
                "## Free and Pro",
                "CandidBall is free to play, with ads. Club Link is free. CandidBall Pro is an optional subscription that:",
                "• removes all ads;",
                "• unlocks every other game, including Perfect Fit and games we add later;",
                "• unlocks Custom rules for every game (rounds, shot clock, leagues and locks).",
                "We may add, change or remove games and features over time. If we remove something Pro relies on, Pro will still unlock everything else.",
                "## Subscriptions, free trial and payment",
                "• Monthly: £2.99 a month, no free trial.",
                "• Yearly: £14.99 a year, with a 7-day free trial for new subscribers.",
                "Prices are shown in the app in your local currency before you buy, and may include tax.",
                "• Payment: Apple charges your Apple Account when you confirm the purchase, or when the free trial ends.",
                "• Auto-renewal: your subscription renews automatically for the same length and price unless you cancel at least 24 hours before the current period ends. Apple charges the renewal within the 24 hours before it.",
                "• Free trial: one per Apple Account. If you don't cancel at least 24 hours before the trial ends, the yearly subscription starts and is charged.",
                "• Cancelling: in the Settings app, tap your name, then Subscriptions, then CandidBall Pro. You keep Pro until the end of the period you've paid for. Deleting the app does not cancel the subscription.",
                "• Refunds: Apple handles all payments and refunds, under its own rules. Request one at https://reportaproblem.apple.com. This doesn't affect your legal rights as a consumer.",
                "• Price changes: if the price goes up, Apple will tell you in advance and, where required, ask you to agree before your subscription renews at the new price.",
                "• Restoring: Pro follows your Apple Account. Use Restore purchases in the app on a new phone.",
                "## Ads",
                "The free version shows ads from Google AdMob, between matches and on some screens. We ask for ads rated for general audiences and not personalised, but we don't make or control them. Ads may link to other apps and websites, which have their own terms.",
                "## Playing fair and safely",
                "CandidBall is a party game. Please play it somewhere safe, take breaks, and don't use it in a way that breaks the law or hurts anyone. Names typed into the squad stay on your phone; keep them friendly.",
                "## Football content",
                "The footballer list is built from public sources, including Wikidata and Wikipedia. It covers players at the game's clubs from 2000 onwards, and it can be incomplete or out of date. The app's answer checking is the referee, and where it gets something wrong the group can score an answer by hand. Footballer details are for fun, not a record to rely on.",
                "CandidBall is not affiliated with, endorsed by or sponsored by any football club, league, federation or player. Club, league and player names are used only to identify them, and belong to their owners.",
                "## Our liability",
                "We make CandidBall with care, but we provide it \"as is\". We don't promise it will always be available, error-free or suit every purpose. To the extent the law allows, we are not responsible for losses that weren't foreseeable, for loss of data or business, or for anything caused by events outside our control.",
                "Nothing in these terms limits liability that can't be limited by law, such as for death or personal injury caused by our negligence, for fraud, or your statutory rights as a consumer (in the UK, under the Consumer Rights Act 2015).",
                "## Apple",
                "These terms are between you and us, not Apple. Apple is not responsible for the app or its content, and has no obligation to provide maintenance or support for it. If the app fails to meet any warranty that applies, you may notify Apple, and Apple will refund the purchase price (if any); Apple has no other warranty obligation. Apple is not responsible for any claims relating to the app, including product liability, legal or regulatory compliance, consumer protection, or intellectual property claims; we are, as these terms describe. Apple and its subsidiaries are third-party beneficiaries of these terms and may enforce them. You confirm you are not in a country under a US government embargo or on a US government list of prohibited or restricted parties.",
                "## Ending these terms",
                "You can stop using CandidBall at any time by deleting it; cancel any subscription in Settings first. We may suspend access to the app if these terms are seriously broken.",
                "## Changes to these terms",
                "We may update these terms, for example when we add features or the law changes. The new version will be in the app and at https://www.candidball.com/terms with a new date. If a change matters, we'll tell you in the app. Continuing to use CandidBall after a change means you accept it.",
                "## Law and contact",
                "These terms are governed by the laws of England and Wales. If you live elsewhere in the UK or in the EU, you also keep the protection of the mandatory consumer laws where you live, and can bring a claim in your local courts.",
                "Questions or complaints: nemibullastudios@gmaill.com, or Nemibulla Ltd, We'll reply as soon as we can."
            ]
        }
    }
}
