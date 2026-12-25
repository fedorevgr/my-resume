#let page-margin-x = 1.25cm
#let page-margin-y = 1.05cm
#let base-font = "New Computer Modern"
#let base-font-size = 9.5pt
#let name-font-size = 20pt
#let role-font-size = 10.5pt
#let meta-font-size = 9pt
#let section-font-size = 11pt
#let rule-thickness = 0.45pt
#let rule-offset = -0.32em
#let entry-indent = 0.4cm
#let section-gap-above = 8pt
#let section-gap-below = 4pt
#let entry-gap = 5pt
#let bullet-indent = 0.4cm
#let bullet-gap = 2.5pt
#let skills-gap = 2.8pt
#let portrait-width = 2.25cm
#let portrait-height = 3.0cm
#let header-gutter = 12pt
#let ink-color = rgb("#111111")
#let frame-color = rgb("#333333")

#set document(
  title: "Евграфов Фёдор — Backend Developer",
  author: "Евграфов Фёдор",
)

#set page(
  paper: "a4",
  margin: (
    top: page-margin-y,
    bottom: page-margin-y,
    left: page-margin-x,
    right: page-margin-x,
  ),
)

#set text(
  font: base-font,
  size: base-font-size,
  fill: ink-color,
  lang: "ru",
)

#set par(
  leading: 0.55em,
  spacing: 0.55em,
  justify: false,
)

#show link: it => text(fill: ink-color, it)

#let section(title) = {
  v(section-gap-above, weak: true)
  block(breakable: false, width: 100%)[
    #text(size: section-font-size)[#smallcaps(title)]
    #v(rule-offset)
    #line(length: 100%, stroke: rule-thickness + ink-color)
  ]
  v(section-gap-below, weak: true)
}

#let entry-header(title, subtitle, dates) = {
  block(breakable: false, width: 100%)[
    #strong(title) \
    #emph(subtitle) #h(1fr) #emph(dates)
  ]
}

#let entry(title, subtitle, dates, body) = {
  pad(left: entry-indent)[
    #entry-header(title, subtitle, dates)
    #if body != none {
      v(2pt)
      body
    }
  ]
  v(entry-gap, weak: true)
}

#let sub-entry(subtitle, dates, body) = {
  pad(left: entry-indent)[
    #block(breakable: false, width: 100%)[
      #emph(subtitle) #h(1fr) #emph(dates)
    ]
    #if body != none {
      v(2pt)
      body
    }
  ]
  v(entry-gap, weak: true)
}

#let project-entry(name, repo-url, stack, body) = {
  pad(left: entry-indent)[
    #block(breakable: false, width: 100%)[
      #strong(name)
      #if repo-url != none [
        #h(0.25em) | #h(0.25em) #underline(link(repo-url)[GitHub]) (private)
      ]
      #h(0.25em) | #h(0.25em)
      #emph(stack)
    ]
    #v(2pt)
    #body
  ]
  v(entry-gap, weak: true)
}

#let bullets(..items) = {
  set list(
    indent: bullet-indent,
    body-indent: 0.45em,
    spacing: bullet-gap,
    marker: [•],
  )
  for item in items.pos() [
    - #item
  ]
}

#grid(
  columns: (1fr, auto),
  column-gutter: header-gutter,
  align: (left + horizon, right + horizon),
  [
    #text(size: name-font-size)[#smallcaps[Евграфов Фёдор]]
    #v(-0.2em)
    #text(size: role-font-size, weight: "bold")[Backend Developer (Java / Kotlin / Rust / Python)]
    #v(0.25em)
    #text(size: meta-font-size)[
      Москва · Офис, гибрид или удалённо
    ]
    #v(0.1em)
    #text(size: meta-font-size)[
      #link("mailto:lpacwms3000@gmail.com")[lpacwms3000\@gmail.com] |
      #link("mailto:lpacwms3000@mail.ru")[lpacwms3000\@mail.ru] |
      #link("https://github.com/fedorevgr")[GitHub] |
      #link("https://t.me/earlovv")[Telegram]
    ]
  ],
  [
    #box(
      width: portrait-width,
      height: portrait-height,
      clip: true,
      stroke: rule-thickness + frame-color,
    )[
      #image(
        "portrait.jpg",
        width: 100%,
        height: 100%,
        fit: "cover",
      )
    ]
  ],
)

#section[Образование]

#entry(
  [МГТУ им. Н. Э. Баумана],
  [Бакалавриат, «Программная инженерия» (кафедра ИУ7)],
  [Сентябрь 2023 — настоящее время],
  none,
)

#entry(
  [Backend Академия Т-Банка],
  [Разработка на языке Java],
  [Август 2025 — Январь 2027],
  none,
)

#section[Опыт работы]

#entry(
  [ИнтелСервис],
  [Специалист по внедрению ПО / Backend Java],
  [Август 2025 — настоящее время],
  bullets(
    [Взаимодействовал с заказчиком при внедрении ПО: сбор требований, составление технических заданий, интеграция и сопровождение проекта.],
    [Разработал веб-приложение анализа уклонов маршрутов карьерных самосвалов на Java и Spring Boot (Spring Data JPA, H2, Thymeleaf, Plotly): парсинг телеметрии GPX и VBO, фильтрация шумов (фильтр Калмана и векторный фильтр), расчёт скорости и уклонов, авторазметка сегментов, рендеринг карт-тайлов и локальное хранилище вложений с SHA3-256 адресацией.],
  ),
)

#sub-entry(
  [QA / Java-разработчик],
  [Февраль — Май 2024],
  bullets(
    [Тестировал систему учёта оборудования горнодобывающей промышленности (unit-, интеграционное и BDD-тестирование) и разрабатывал вспомогательные сервисы на Java.],
  ),
)

#entry(
  [Qoollo],
  [Backend Rust (летняя практика)],
  [Июнь — Август 2025],
  bullets(
    [Разработал высоконагруженный сервис регистрации нарушений СИМ на Rust (Tokio, Tonic gRPC / gRPC-stream, ClickHouse, MinIO, Docker): асинхронный приём потоковых событий с синхронизацией доступа и согласованным сохранением метаданных и изображений.],
  ),
)

#sub-entry(
  [Python / ML (летняя практика)],
  [Июнь — Август 2024],
  bullets(
    [Разработал модуль семантического анализа текстов встреч на Python (Hugging Face, токенизаторы, BERT-подобные модели, Jupyter Notebook): извлечение ключевых элементов контекста (места, время, участники, темы) и предсказание эмоциональной окраски встречи.],
  ),
)

#section[Проекты и достижения]

#project-entry(
  [LinkTracker],
  none,
  [Java, Spring Boot 4, PostgreSQL, Apache Kafka (Avro), Valkey, Spring gRPC, LM Studio, k6, Prometheus, Grafana, OpenTelemetry, Docker Compose],
  bullets(
    [Разработал многомодульный сервис отслеживания обновлений ссылок (bot, scrapper, ai-agent; семестровый проект Backend Академии Т-Банка) с Telegram-ботом и AI-агентами на базе LM Studio. Настроил обмен событиями через Apache Kafka (Avro, Schema Registry), кеширование в Valkey (single/cluster), хранение в PostgreSQL, тесты WireMock (HTTP/gRPC), нагрузочное тестирование в k6 и сбор метрик в Prometheus, Grafana и OpenTelemetry.],
  ),
)

#project-entry(
  [MAS-Overseer],
  "https://github.com/fedorevgr/MAS-Watchdog",
  [Kotlin, Spring Boot, Python, PostgreSQL, Liquibase, Redis Pub/Sub, OpenTelemetry, Testcontainers, Docker],
  bullets(
    [Разработал распределённую систему мониторинга и исполнения задач мультиагентной системы (бэкенд на Kotlin / Spring Boot и агенты-воркеры на Python). Спроектировал OLTP-схему в 3НФ с миграциями Liquibase, координацию агентов через топики Redis Pub/Sub, CLI-управление на Spring Shell, экспорт метрик и трассировок в Prometheus / OpenTelemetry и интеграционные тесты на Testcontainers.],
  ),
)

#project-entry(
  [Reinforce Market-Action Arena],
  "https://github.com/fedorevgr/reinforcement-sydnye-sweetnie",
  [Python, PyTorch, CatBoost, Polars, Optuna, MLflow],
  bullets(
    [Разработал офлайн-стратегию выбора торговых действий на высокочастотных микроструктурных данных криптовалютного рынка (сетка 200 мс) под ограничения песочницы 1 vCPU и 16 ГБ RAM. Обучил 2-слойную ValueGRU (56 тыс. параметров, 229 КБ) для оценки преимуществ Беллмана (DP) и бейзлайн на CatBoost с подбором гиперпараметров в Optuna и трекингом в MLflow; на локальной валидации получено +262.40 bps (89.7% win rate), скор на платформе 1315.86.],
  ),
)

#project-entry(
  [Optical Raytracer],
  "https://github.com/fedorevgr/course-refraction-graphics-inator",
  [Rust, Rayon, nalgebra, egui, Criterion],
  bullets(
    [Разработал движок трассировки лучей на Rust с моделированием преломления и оптических явлений, загрузкой 3D-моделей из STL и конфигурацией сцен в YAML. Реализовал многопоточный рендеринг на Rayon, десктопный GUI на egui / eframe и бенчмарки производительности на Criterion.],
  ),
)

#section[Навыки]

#pad(left: entry-indent)[
  #set par(spacing: skills-gap)
  *Языки:* Java, Kotlin, Rust, Python, C, SQL

  *Фреймворки и библиотеки:* Spring Boot, Spring Data JPA, Spring gRPC, Tokio, Tonic, PyTorch, CatBoost, Polars

  *Хранилища и очереди:* PostgreSQL, ClickHouse, Redis / Valkey, Apache Kafka (Avro), MinIO, H2

  *Инфраструктура и инструменты:* Docker, Git, Linux, Liquibase, Testcontainers, k6, Prometheus, Grafana, OpenTelemetry, Optuna, MLflow

  *Иностранные языки:* Английский (C1, TOEFL iBT 100/120, 5.0/6), Немецкий (A2/B1)
]
