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
// Resume Content - Tailored for Annapurna Labs (AWS)
// =====================================

#resume(
  name: "TZVI YISRAEL BEN DAVID",
  role: "COMPUTER SCIENCE STUDENT / DEVELOPER",
  contact: (
    location: "Jerusalem, IL",
    email: "tzvi1000000@gmail.com",
    phone: "058-6699123",
    github: "github.com/TzviYisrael",
    linkedin: "linkedin.com/in/tzviysraelbendavid"
  ),
  skills: (
    "C / C++",
    "Assembly (x86)",
    "Linux Systems",
    "Python",
    "Java",
    "ESP32 & Embedded Systems",
    "Data Structures & Algorithms",
    "Multi-threading",
    "Git"
  ),
  languages: (
    "Hebrew - Native",
    "English - Professional Proficiency"
  ),
  [

== PROFILE
Third-year Computer Science student specializing in system-level development and hardware-software integration. Experienced in C programming, real-time data processing, and multi-threaded architectures. Strong background in building complex technical systems, from embedded IoT solutions to high-performance renderers.

== EDUCATION
*BSc. Computer Science* #h(1fr) 2023–2026 (Expected) \
Lev Academic Center, Jerusalem \
- Relevant Coursework: Operating Systems, Computer Architecture,\ C/C++ Programming.

== EXPERIENCE
*C Programming Instructor* #h(1fr) 2024 – 2025 \
_The Cyber Education Center_
- Taught low-level programming in C, focusing on memory management, pointers, and efficient algorithms.
- Guided students through debugging and technical communication for complex programming concepts.

== PROJECTS
*Multi-threaded 3D Renderer (Java)* #h(1fr) 2024 \
- Developed a high-performance renderer with lighting simulation and custom model support.
- Optimized performance using multi-threading to handle intensive mathematical computations.

*Hybrid Tracking System (Hackathon Winner)* #h(1fr) 2024 \
- Built a system combining camera streams with RFID sensors to localize objects in 3D space.
- Integrated real-time data from multiple hardware inputs using Python.
- Awarded *“Most Technically Complex”* project.

*Embedded Stopwatch (ESP32)* #h(1fr) 2026 \
- Implemented a baby feeding stopwatch system using ESP32 and OLED hardware, focusing on low-level logic.

== MILITARY SERVICE
*Infantry Soldier, Givati Brigade* #h(1fr) 2019–2021 \
Hesder Program

]
)
