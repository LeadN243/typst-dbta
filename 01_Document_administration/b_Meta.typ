// -----------------------------
// MUST BE CHANGED BY THE USER
// -----------------------------
// Port of b_Meta.tex — all meta information of this document.
// In Typst there is no preamble: this file defines a dictionary that is
// imported by main.typ and the other administration files.

#let meta = (
  // -----------------------------
  // BOOLEAN FOR DECISION B/M THESIS OR DISSERTATION
  // true: Dissertation, false: Bachelor/Master thesis
  // -----------------------------
  is-diss: false,

  // -----------------------------
  // BOOLEAN FOR DECISION MASTER OR BACHELOR THESIS
  // true: Master thesis, false: Bachelor thesis
  // -----------------------------
  is-mt: true,

  // -----------------------------
  // BOOLEAN FOR DECISION EMBARGO NOTICE
  // true: thesis contains an embargo notice due to a confidentiality
  // agreement between company and TU Berlin
  // -----------------------------
  contains-en: false,
  company-name: "Firmenname (definiert in b_Meta.typ)",

  // -----------------------------
  // DOCUMENT LANGUAGE (replaces the babel package)
  // "de" = German (default of the original template, ngerman),
  // "en" = English. Affects headings, captions, quotes, hyphenation,
  // and the decimal marker of the num/qty commands.
  // -----------------------------
  language: "de",

  // -----------------------------
  // TITLE, AUTHOR, AND DOCUMENT TYPE
  // -----------------------------
  title: "This Is a Very Good Title That Illustrates What This Great Piece of Work Is All About and That Gives an Impression of What a Long Title Looks Like",
  author: "First name middle name last name",
  author-degree: "M. Sc.",
  orcid: "XXXX-XXXX-XXXX-XXXX",

  // -----------------------------
  // FOR BACHELOR/MASTER THESIS
  // -----------------------------
  course-of-study: "Mein Studiengang",
  matriculation-number: "XXXXXX",
  advisor: "My advisor, M.Sc.",

  // -----------------------------
  // KEYWORDS FOR THE ABSTRACT
  // -----------------------------
  german-keywords: "Schlüsselwort1, Schlüsselwort2, Schlüsselwort3",
  english-keywords: "Keyword1, Keyword2, Keyword3",

  // -----------------------------
  // FOR DISSERTATION
  // -----------------------------
  chairman: "Prof. Dr.-Ing. habil. Martina Superwichtig",
  second-reviewer: "Prof. Dr.-Ing. Hans-Georg Wichtig",
  day-of-defense: "1. Januar 2020",
)

// -----------------------------
// NOT TO BE CHANGED BY THE USER
// -----------------------------
#let meta = meta + (
  university: "Technische Universität Berlin",
  faculty: "Fakultät III – Prozesswissenschaften",
  institute: "Institut für Prozess- und Verfahrenstechnik",
  department: "Fachgebiet Dynamik und Betrieb technischer Anlagen",
  place: "Berlin",
  supervisor: "Prof. Dr.-Ing. Christian Hoffmann",
  // true: document in styleguide mode (forces dissertation layout)
  is-sg: false,
  version: "3.7.1 (Typst port)",
)

// Styleguide mode forces dissertation mode (as in the original template)
#let meta = if meta.is-sg { meta + (is-diss: true) } else { meta }

// Derived values (equivalent of the \ifthenelse constructs in b_Meta.tex)
#let lang = meta.language
#let document-type = if meta.is-diss {
  "Dissertation"
} else if meta.is-mt {
  "Master's Thesis"
} else {
  "Bachelor's Thesis"
}
#let first-reviewer = meta.supervisor
#let meta = meta + (first-reviewer: first-reviewer, document-type: document-type)

// Localization helper: L(english, german) — replaces \iflanguage{...}{...}{...}
#let L(en, de) = if lang == "en" { en } else { de }

// Subtitle English
#let eng-subtitle = [
  Thesis in partial fulfillment of the requirements for the degree \
  #if meta.is-mt [Master] else [Bachelor] of Science
  (#if meta.is-mt [M.Sc.] else [B.Sc.])
]

// Subtitle German
#let ger-subtitle = [
  Wissenschaftliche Arbeit zur Erlangung des Grades \
  #if meta.is-mt [Master] else [Bachelor] of Science
  (#if meta.is-mt [M.Sc.] else [B.Sc.])
]

// Full author line as on the cover (degree + name)
#let author-line = [#meta.author-degree \ #meta.author]

// Localized dates (replaces datetime2 with useregional)
#let months-en = ("January", "February", "March", "April", "May", "June",
  "July", "August", "September", "October", "November", "December")
#let months-de = ("Januar", "Februar", "März", "April", "Mai", "Juni",
  "Juli", "August", "September", "Oktober", "November", "Dezember")

// Month and year in the document language (replaces \monthyeardate)
#let month-year = {
  let now = datetime.today()
  let months = if lang == "en" { months-en } else { months-de }
  [#months.at(now.month() - 1) #now.year()]
}

// Full date in the document language (replaces \today)
#let today-long = {
  let now = datetime.today()
  if lang == "en" {
    [#months-en.at(now.month() - 1) #now.day(), #now.year()]
  } else {
    [#(now.day()). #months-de.at(now.month() - 1) #now.year()]
  }
}
