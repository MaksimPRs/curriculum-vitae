#import "dsl.typ" // by default imported within a 'dsl' namespace

#show: dsl.cv-theme

#dsl.contact-info(
  name: "Maksim Protasevich",
  location: "Poland",
  contact: (
    link("mailto:bnqc7um7k@mozmail.com")[Email],
    link("https://rebrand.ly/maksim-p-cv")[LinkedIn], // Use short link
  ),
)

#dsl.summary[
  Software engineer with 12+ years of experience in backend development of reliable and distributed systems with a
  focus on Rust. Proven experience of making performant and scalable systems with robustness in mind. Developer backed
  by Math reasoning who has a passion for creating efficient software.
]

#dsl.experience(
  dsl.entry(
    position: "Software Engineer",
    company: "Spribe",
//    location: "Remote",
    dates: (dsl.ymd(2022, 12, day: 19), dsl.ymd(2026, 9, day: 17)),
    achievements: [
      - Designed an internal Java framework for defining state-machine and processing its transitions;
      - Proposed and implemented an internal multi-layered caching mechanism on top of Caffeine and Redis for
        L1 and L2 levels respectively for an extensively used workflow in internal library;
      - Initiated a research, which saved company's resources by proving the pointless of the refactoring, proposed
        by another team;
      - Recognized the complexity of work process in other team and provided the solution to simplify it.
    ],
//    tech-stack: ("Java 17-25", "Spring Boot", "PostgreSQL", "Redis", "Caffeine", "Docker", "OpenLens", "Mockito", "JUnit5", "Instancio"),
  ),
  dsl.entry(
    position: "Software Engineer",
    company: "Surprise.com",
//    location: "Lviv, Ukraine, Hybrid",
    dates: (dsl.ymd(2021, 12, day: 21), dsl.ymd(2022, 9, day: 12)),
    achievements: [
      - Designed a distributed wallet-service based on SAGA pattern;
      - Reimplemented a part of monolithic Ruby application by providing 2 Java microservices implementations, made
        from scratch;
      - Communicated with the devops team to help them improve the maintenance over our infrastructure and speed up
        builds by addressing caching issues.
    ],
//    tech-stack: ("Java 17", "Spring Boot", "PostgreSQL", "AWS", "Docker", "OpenLens", "Redis", "Mockito", "JUnit"),
  ),
  dsl.entry(
    position: "Software Engineer",
    company: "ObjectStyle",
//    location: "Minsk, Belarus, Hybrid",
    dates: (dsl.ymd(2019, 12, day: 1), dsl.ymd(2021, 11, day: 3)),
    achievements: [
      - Maintained 3 projects on my own;
      - Unified and simplified CI/CD flows for a bunch of projects within the company with the help of Bamboo Specs.
    ],
//    tech-stack: ("Java 8", "Bootique", "Apache Cayenne", "LinkMove", "Docker", "Bamboo Specs"),
  ),
  dsl.entry(
    position: "Software Engineer",
    company: "Synesis",
//    location: "Minsk, Belarus",
    dates: (dsl.ymd(2017, 8, day: 1), dsl.ymd(2019, 8, day: 1)),
    achievements: [
      - Designed and implemented new communication protocol for the existing messenger app, preserving backward
        compatibility with old clients;
      - Redesigned DB structure for effective data storage and data reads;
      - Accomplished a zero-downtime migration on a schemaless DB named Datastore with 95% of data preservation;
      - All the changes in total resulted in:
        - Reduced total bills on cloud infrastructure by 66%; // $3,600 -> $1,200
        - Reduced load on Datastore by 45%; // mostly thanks to read ops
        - Let us reduce instance count by 50%; // from 7-8 instances to 3-4
        - P99 latency reduced from roughly 4s to less than 250ms.
    ],
//    tech-stack: ("Java 8", "Spring Framework", "GAE Endpoints", "GAE Datastore", "GAE Memcache", "Cloud Tasks (former Task Queue)", "Swagger", "Elasticsearch", "TestNG", "Mockito"),
  ),
  dsl.entry(
    position: "Software Engineer",
    company: "ISSoft Solutions (Coherent Solutions)",
//    location: "Minsk, Belarus",
    dates: (dsl.ymd(2014, 6, day: 1), dsl.ymd(2017, 4, day: 7)),
    achievements: [
      - Started to promote new language features to the team as soon Java 8 has been approved for the project. Even
        though I’ve been just a junior, my team mates valued my suggestions as those made our code way cleaner.
    ],
//    tech-stack: ("Java 6-8", "Spring Framework", "Spring MVC", "Hybris", "guava"),
  ),
)

//#pagebreak();

#dsl.education(
  dsl.entry(
    position: "Student",
    company: "Rust Accelerator, Let’s Get Rusty",
    dates: (dsl.ymd(2026, 9, day: 13), dsl.ymd(2027, 4, day: 1)),
    achievements: [
      - Designed and implemented a distributed in-memory KV-storage based on the RAFT algorithm.
        #link("https://github.com/MaksimPRs/kiwi/")[Project Link]
    ],
  ),
  dsl.entry(
    position: "Student",
    company: "Belarusian State University",
//    location: "Minsk, Belarus",
    dates: (none, dsl.ymd(2015, 7)),
    achievements: [
      - Bachelor’s degree in Computer Science;
      - Studied distributed systems and investiagted concurrency issues;
      - Made research on efficiency of multiprocessing on CUDA framework compared to other tools for multi-core
        processing on graphic cards.
    ],
  ),
)

#dsl.skills(
  ("Relevant Stack", ("Rust", "Tokio", "Java 17-25", "Spring", "JUnit")),
  ("Tools", ("Swagger", "PostgreSQL", "Redis", "Docker", "K8s", "OpenLens", "GCP", "AWS")),
)
