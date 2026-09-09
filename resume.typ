// =====================================
// Resume Template
// =====================================

// --- Spacing Constants ---
#let heading_to_content_spacing = 0.8em
#let item_list_spacing = 1.1em

#let icon(path) = box(
  image(path, height: 1.1em),
  inset: (left: 0.0em),
  baseline: 20%
)

#let resume(
  name: "",
  role: "",
  contact: (
    location: "",
    email: "",
    phone: "",
    github: "",
    linkedin: ""
  ),
  skills: (),
  languages: (),
  body
) = [

  #set document(title: name, author: name)

  #set page(
    margin: (x: 1.5cm, top: 1.5cm, bottom: 1.5cm),
    footer-descent: 0.5cm,
    footer: [
      #line(length: 100%, stroke: 0.5pt)
    ]
  )

  #set text(font: "DejaVu Sans", size: 9pt)

  #show heading.where(level: 2): it => [
    #text(size: 11pt, weight: "regular", tracking: 0.08em)[#upper(it.body)]
    #v(heading_to_content_spacing, weak: true)
  ]

  #align(center)[
    #text(size: 20pt, weight: "bold", tracking: 0.3em)[#name] \
    #v(0.5em)
    #text(size: 12pt, tracking: 0.08em)[#role]
  ]

  #v(0.2em)
  #line(length: 100%, stroke: 0.5pt)
  #v(1em)

  #grid(
    columns: (1.2fr, 2.5fr),
    gutter: 1.5em,
    rows: (auto),

    block(
      fill: rgb("#f6f6f6"),
      inset: 1.2em,
      outset: (left: 1.5cm, bottom: 0pt),
      radius: (right: 4pt),
      width: 100%,
      [
        == CONTACT
        #stack(
          spacing: item_list_spacing,
          [#icon("icons/home_pin.svg") #contact.location],
          [#icon("icons/mail.svg") #contact.email],
          [#icon("icons/mobile.svg") #contact.phone],
          [#icon("icons/git.svg") #underline[#link("https://" + contact.github)[#contact.github]]],
          [#icon("icons/linkedin.svg") #underline[#link("https://" + contact.linkedin)[#contact.linkedin]]]
        )

        #v(item_list_spacing)
        #line(length: 100%, stroke: (thickness: 0.8pt, dash: "densely-dashed", paint: gray))
        #v(item_list_spacing)

        == TECHNICAL SKILLS
        #stack(
          spacing: item_list_spacing,
          ..skills.map(s => [#s])
        )

        #v(item_list_spacing)
        #line(length: 100%, stroke: (thickness: 0.8pt, dash: "densely-dashed", paint: gray))
        #v(item_list_spacing)

        == LANGUAGES
        #stack(
          spacing: item_list_spacing,
          ..languages.map(l => [#l])
        )
      ]
    ),

    [
      #pad(top: 0.5em)[
        #body
      ]
    ]
  )
  #v(1fr)
]
// =====================================
// Resume Content - Game Developer / Nitro Studios
// =====================================

#resume(
  name: "TZVI YISRAEL BEN DAVID",
  role: "GAME DEVELOPER / CS STUDENT",
  contact: (
    location: "Jerusalem, IL",
    email: "tzvi1000000@gmail.com",
    phone: "058-6699123",
    github: "github.com/TzviYisrael",
    linkedin: "linkedin.com/in/tzviysraelbendavid"
  ),
  skills: (
    [*Design*],
    [Game Design, Systems & Level Design],
    [Balancing, Playtesting & Iteration],
    [],
    [*Game Dev*],
    [Godot 4.x, 2D/3D, Shaders],
    [Mobile Export (Android)],
    [],
    [*Programming Languages*],
    [GDScript, C/C++, Python, Java],
    [],
    [*Art & Tools*],
    [3D Modeling (Blender)],
    [Git, LLM-assisted Development]
  ),
  languages: (
    "Hebrew - Native",
    "English - Professional Proficiency"
  ),
  [

== PROFILE
Self-taught programmer since age 15 with a love of making games, now a 4th-year Computer Science student and solo Godot developer. I designed and built three original games from scratch spanning roguelike survival, cozy sim and fast-paced battler genres. I iterate on mechanics, balance and feel through playtesting and I model my own 3D art. Fast learner who takes ownership from prototype to polished playable build, excited by live games and building for millions of players.

== EDUCATION
*BSc. Computer Science* #h(1fr) 2023–2026 (Expected) \
Lev Academic Center, Jerusalem \
- Relevant Coursework in Algorithms, 3D Graphics, \
Data Structures and OOP.

== EXPERIENCE
*C Programming Instructor* #h(1fr) 2024 – 2025 \
_The Cyber Education Center_
- Taught low-level programming in C, focusing on memory management, pointers, and efficient algorithms.
- Guided students through debugging and technical communication for complex programming concepts.

== PROJECTS
*Runes of Survival – Roguelike Survival with Jigsaw-Puzzle Spellcraft (Godot 4.6)* #h(1fr) 2026 \
- Designed a roguelike survival game fused with jigsaw-puzzle spellcraft where players slot rune pieces into spell shapes to build custom combos, tuned for replayability and build variety.
- Built it in GDScript with data-driven spells, procedural rune generation and persistent saves, working with LLM-assisted development tools.

*The Tower of Arcane Arts – Cozy Demon-Summoning Simulator (Godot 4.6)* #h(1fr) 2025 – 2026 \
- Designed a cozy summoning fantasy where players draw ink circles, arrange ritual items and discover demons through experimentation, built for discovery and atmosphere rather than combat.
- Built it as a 2D/3D mix with GPU ink drawing and JSON-driven content, including self-modeled 3D tower assets.

*Wiz – Fast-Paced Magic Fighting Game (Godot 3.x)* #h(1fr) 2024 \
- Designed fast skill-based duels where players draw spell patterns under pressure with slow-mo casting, using a 10-spell kit built for mind games and counterplay.
- Balanced it across 7 versioned builds driven by playtesting, in a portrait mobile layout.

== MILITARY SERVICE
*Infantry Soldier, Givati Brigade* #h(1fr) 2019–2021 \
Hesder Program

]
)
