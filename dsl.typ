// ---------------------------- Theme ---------------------------------
// Every style knob lives in this one dictionary; the components below read
// from it and never hard-code a length, size or colour.
//
// Groups whose keys match a function's parameters are spread straight into it,
// so a rule costs one line instead of one line per parameter:
//
//   theme.page    -> set page(..theme.page)
//   theme.text    -> set text(..theme.text)
//   theme.par     -> set par(..theme.par)
//   theme.list    -> set list(..theme.list)
//   theme.block   -> block(..theme.block)            (via `cv-block`)
//   theme.heading -> cv-block(..theme.heading, …)    (overrides the frame)
//   theme.entry   -> cv-block(..theme.entry, …)
//   theme.skills  -> cv-block(..theme.skills)…
//   theme.grid.contact, theme.grid.entry-header -> spread into `grid(..)`
//
// The rest are plain lookups: sizes, gap, rule, link, align, separator,
// duration.

#let defaults = (
  indent: 0.5em,
  spacing: 0.5em,
  gutter: 1em,
)
#let theme = (
  // ---- page format & paddings --------------------------------------
  page: (
    paper: "a4",
    margin: (x: 7.5mm, top: 7.5mm, bottom: 7.5mm),
  ),

  // ---- body text ---------------------------------------------------
  text: (
    font: "New Computer Modern",
    lang: "en",
    size: 11pt,
  ),

  // ---- sizes of the other lines ------------------------------------
  sizes: (
    name: 16pt,
    contact: 10pt,
    heading: 15pt,
  ),

  // ---- paragraphs --------------------------------------------------
  par: (
    justify: true,
    leading: defaults.spacing,
    spacing: 1.5em, // unknown effect
  ),

  // ---- list markers & indents --------------------------------------
  // `marker` cycles by nesting depth (level 1, level 2, …).
  list: (
    marker: ([•], [◦]),
    indent: defaults.indent,
    body-indent: defaults.indent,
    spacing: defaults.spacing,
    tight: true,
  ),

  // ---- shared block frame ------------------------------------------
  // Every block starts from these three; a component below overrides only the
  // side that differs, so the common paddings stay defined in one place.
  block: (
    above: 0em, // space before the block
    below: 1.5em, // space after the block
    width: 100%,
  ),
  heading: (above: 1.5em, below: 1.0em),
  entry: (below: 1.5em),
  skills: (above: 0.5em, below: 0pt),

  // ---- gaps inside those blocks ------------------------------------
  gap: (
    heading: defaults.spacing, // space between title -> rule
    entry: 0.75em,  // header row -> location -> bullets
  ),

  // ---- column layouts ----------------------------------------------
  // Each group is spread straight into `grid(..)`.
  grid: (
    // Page head line: location left, name centred, links right.
    contact: (
      columns: (1fr, auto, 1fr),
      column-gutter: defaults.gutter,
      align: (left + horizon, center + horizon, right + horizon),
    ),
    // Entry header row: position left, company centred, dates right.
    entry-header: (
      columns: (1fr, auto, 1fr),
      column-gutter: defaults.gutter,
      align: (left + horizon, center + horizon, right + horizon),
    ),
  ),

  // ---- hairlines ---------------------------------------------------
  rule: (
    start: (-7.5pt, 0pt),
    length: 100% + 15pt,
    stroke: 0.8pt,
  ),

  // ---- links -------------------------------------------------------
  link: (
    color: rgb("#0074d9"),
    stroke: 0.4pt,
    offset: 2.5pt,
  ),

  // ---- alignment of single lines -----------------------------------
  align: (
    heading: left,
  ),

  // ---- separators for joined arrays --------------------------------
  separator: (
    items: ", ",
    contact: " · ",
  ),

  // ---- date ranges -------------------------------------------------
  duration: (
    format: "[month repr:short] [year]",
    year-format: "[year]",
    separator: " — ",
  ),
)

// One scope in which the document gets the theme above. Module-level
// `#set`/`#show` rules never leave this file, hence the wrapper:
//   #import "dsl.typ": *
//   #show: cv-theme
#let cv-theme(body) = {
  set page(..theme.page)
  set text(..theme.text)
  set par(..theme.par)
  set list(..theme.list)
  // Delete this line for plain black links instead of blue underlined ones.
  show link: it => underline(
    text(it, theme.link.color),
    stroke: theme.link.stroke + theme.link.color,
    offset: theme.link.offset,
  )
  body
}

// ---------------------------- Components ----------------------------
// Frame shared by every block: `theme.block`, overridden by extra arguments.
#let cv-block(body, ..overrides) = block(..theme.block, ..overrides, body)

// Emphasis: positions, companies, labels.
#let bold(x) = text(weight: "bold", x)

// Array of strings/content -> "a<sep>b<sep>c"; anything else passes through.
#let join-as-text(x, sep: theme.separator.items) = if type(x) == array { x.join(sep) } else { x }

// `duration` as a (start, end) tuple of datetimes; either side may be `none`.
//   (ymd(2024, 12), none)              -> "Dec 2024 — Present"
//   (ymd(2022, 1), ymd(2024, 11))      -> "Jan 2022 — Nov 2024"
// The strings are `theme.duration.*`. Plain strings still pass through, so
// existing entries keep working.
#let format-duration(span) = {
  if span == none { return none }
  if type(span) != array { return span }
  let fmt(d) = if d == none {
    "Present"
  } else {
    d.display(theme.duration.format)
  }
  let (from, to) = span
  if from == none and to == none { return [] }
  if from == none { return to.display(theme.duration.year-format) }
  fmt(from) + theme.duration.separator + fmt(to)
}

// First letter upper-case, rest untouched. Strings only: content carries markup.
#let capitalize(s) = if type(s) == str { upper(s.slice(0, 1)) + s.slice(1) } else { s }

// Array of strings/content -> bullet list; a nested array becomes a sub-list.
// Strings are capitalised, content is rendered verbatim. Markers and indents
// come from `theme.list` via `set list` in `cv-theme`.
#let bullets(..items) = {
  let lift(item) = if type(item) == array { bullets(..item) } else { capitalize(item) }
  list(..items.pos().map(lift))
}

// Typst needs a complete date, so fill in the first day of the month.
#let ymd(year, month, day: 1) = datetime(year: year, month: month, day: day)

// Section title + hairline rule.
#let heading(title) = cv-block(
  ..theme.heading,
  stack(
    spacing: theme.gap.heading,
    align(theme.align.heading, text(size: theme.sizes.heading, title)),
    line(..theme.rule),
  ),
)

// Generic section: #section("Projects")[ ...body... ]
#let section(title, ..body) = {
  heading(title)
  body.pos().join()
}

// Page head on one line: `location` flush left, `name` centred, `contact` flush
// right. Named `contact-info`, not `header`, so it does not shadow Typst's
// built-in page `header` element.
//   #contact-info(
//     name: "Firstname Lastname",
//     location: ("Country", "City"),
//     contact: (link("mailto:…")[email], link("https://…")[LinkedIn]),
//   )
#let contact-info(
  location: (),
  name: none,
  contact: (),
  sep: theme.separator.contact,
) = cv-block(
  grid(
    ..theme.grid.contact,
    text(size: theme.sizes.contact, join-as-text(location, sep: sep)),
    text(size: theme.sizes.name, if name == none { [] } else { name }),
    text(size: theme.sizes.contact, join-as-text(contact, sep: sep)),
  ),
)

// One job / degree / position. Every field except `position` is optional.
//   position:     "Senior Rust Engineer"     // left of the header row
//   company:      "Acme"                     // centred in the header row
//   dates:        (ymd(2024, 12), none)      // right of the header row
//   location:     "Berlin, Germany"          // line right below the position
//   achievements: ("shipped x", "wrote y", ("sub a", "sub b"))
// Header row and location are stacked so a wrapped bullet keeps its hanging
// indent (wrapping a list in a block with explicit `below` misplaces it —
// Typst quirk).
#let entry(
  position: none,
  company: none,
  location: none,
  dates: none,
  achievements: none,
  tech-stack: none,
) = {
  let rows = (
    grid(
      ..theme.grid.entry-header,
      bold(position),
      if company == none { [] } else { bold(company) },
      if dates == none { [] } else { format-duration(dates) },
    ),
//    if location != none { bold(location) },
    if achievements != none {
      if type(achievements) == array { bullets(..achievements) } else { achievements }
    },
//    if tech-stack != none { bold("Tech Stack: ") + join-as-text(tech-stack) },
  ).filter(row => row != none) // optional fields that were left out
  cv-block(..theme.entry, stack(spacing: theme.gap.entry, ..rows))
}

// A section that is just a title plus a list of entries.
#let summary(title: "Summary", ..body) = section(title, ..body)
#let experience(title: "Experience", ..entries) = section(title, ..entries)
#let education(title: "Education", ..entries) = section(title, ..entries)

// Labeled one-line rows. Two equivalent forms:
//   #skills(Languages: ("Rust", "Java"), Tools: "…")        // identifier labels
//   #skills(("Soft Skills", ("Mentoring", "Writing")))      // any label
// A named argument or a (label, items) pair becomes one "Label: items" row;
// arrays and strings both work. Named arguments come first, then pairs.
#let skills(title: "Technical Skills", ..categories) = section(title, {
  let rows = categories.named().pairs() + categories.pos()
  for (label, items) in rows {
    cv-block(..theme.skills)[#bold(label): #join-as-text(items)]
  }
})
