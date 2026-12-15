# Marketing

Online tools and playbooks to market and run small businesses. Each client gets a folder under `clients/`. Anything reusable across clients goes in `playbooks/`.

## Clients

| Client | Status | Overview |
| :--- | :--- | :--- |
| CES All Electrical (electrical, solar, appliance repair, Roodepoort) | Active: pre-pilot, awaiting owner intake | [clients/ces_all_electric](clients/ces_all_electric/README.md) |

## Playbooks (reusable)

- [Google Business Profile](playbooks/google-business-profile.md)
- [Review engine](playbooks/review-engine.md)
- [Local SEO pages](playbooks/local-seo-pages.md)
- [Pilot partner model](playbooks/pilot-partner-model.md)

## Conventions

- One folder per client: `clients/<client_slug>/`, with a `README.md` overview and a `facts.md` that holds name, address, phone, hours, services and open (TBC) questions.
- State each fact once, in `facts.md`. Other files link to it.
- Lowercase, hyphenated file names. No client name in file names; the folder gives the context.
- Separate concerns by file: research, roadmap/checklists, intake, commercial terms, technical spec.
- Use `- [ ]` checkboxes only in roadmap and checklist files, so progress is visible in one place.
- Mark unverified or undecided items **TBC** and list them in `facts.md`.
