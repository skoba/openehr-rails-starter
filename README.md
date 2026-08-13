# openehr-rails starter

A Rails app pre-wired with [openehr-rails](https://github.com/skoba/openehr-rails),
the openEHR high-speed development environment for Rails. Generated from
[`templates/openehr_template.rb`](https://github.com/skoba/openehr-rails/blob/master/templates/openehr_template.rb).

## Run it

```sh
bin/rails db:migrate
bin/rails server
```

Then open:

- <http://localhost:3000/openehr> -- admin UI: template management, AQL
  query console, patient timeline
- <http://localhost:3000/openehr/fhir/metadata> -- FHIR R5 CapabilityStatement

## Add your own openEHR template

```sh
rails g openehr:scaffold path/to/template.opt --fhir
rails g openehr:scaffold https://example.com/template.opt --fhir
```

This generates a model, migration, controller, views, i18n locale, and
(with `--fhir`) FHIR R5 `StructureDefinition` profiles from the
Operational Template.

## Docs

See the [openehr-rails README](https://github.com/skoba/openehr-rails) and
[demo walkthrough](https://github.com/skoba/openehr-rails/blob/master/doc/DEMO_ja.md).
