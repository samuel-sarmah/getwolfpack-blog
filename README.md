# Getwolfpack

Getwolfpack is a Ruby on Rails 8 app with PostgreSQL, Devise authentication,
and a tenant-style account model where each account has an owner.

## Tech Stack

- Ruby on Rails 8.1
- PostgreSQL
- Devise
- Haml + Simple Form + Bootstrap
- Turbo/Stimulus/importmap

## Prerequisites

- Ruby (recommended: latest stable 3.x)
- Bundler
- PostgreSQL running locally

## Setup

1. Install gems:

	bundle install

2. Prepare the database:

	bin/rails db:prepare

3. Start the app:

	bin/dev

The app will run on http://localhost:3000.

## Useful Commands

- Start development stack: `bin/dev`
- Setup + start (first time): `bin/setup`
- Run tests: `bin/rails test`
- Run one test file: `bin/rails test test/controllers/accounts_controller_test.rb`

## Main Routes

- `GET /` -> welcome page with Create new account button
- `GET /account/new` -> account + owner registration form
- `POST /account` -> creates account and owner
- `GET /dashboard` -> current dashboard view

## Account and Owner Flow

When creating a new account, the form submits:

- account fields: name, subdomain
- nested owner fields: email, first_name, last_name, password, password_confirmation

The account model accepts nested attributes for owner. Owner membership uses role
owner through memberships.

### Subdomain Normalization

Subdomain input is normalized before validation.

Examples:

- `EduSphere.lvh.me:3000` becomes `edusphere`
- `my-team` stays `my-team`

Validation allows lowercase letters, numbers, and hyphens, and requires a
letter at the beginning.

## Dashboard Behavior

- If there is at least one account, dashboard shows account details and team stats.
- If no account exists, dashboard renders an empty state with a link to create one.

## Troubleshooting

### Unpermitted parameter first_name

If you see unpermitted parameter errors for owner fields, verify strong params
in the accounts controller permit all nested owner attributes.

### Account form submits but nothing is saved

Check validation errors in logs. A common case is invalid subdomain format.
Use a plain subdomain label like `acme` or `acme-team`.

### Dashboard error undefined method name for nil

This happens when dashboard view expects account data but no account is loaded.
The current app handles this with an empty state; if this reappears, verify the
dashboard show action sets account-related instance variables.
