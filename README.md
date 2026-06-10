# slimbytes.nl

Marketing site for Slimbytes — a one-page Rails 8 app with a working,
bilingual (EN/NL) contact form.

## Stack

- Ruby 3.4 / Rails 8.1, Hotwire (Turbo + Stimulus), Tailwind CSS 4
- SQLite + Solid Queue/Cache/Cable (no external services needed)
- Kamal-ready for deployment (standard Rails 8 setup)

## Development

```bash
bin/setup      # installs gems, prepares the database
bin/dev        # runs the server + Tailwind watcher on http://localhost:3000
```

## Content & translations

All copy lives in `config/locales/en.yml` and `config/locales/nl.yml` —
edit text there, not in the views. The Dutch file is a draft translation;
review it before launch. The site serves English at `/` and Dutch at `/nl`.

## Contact form

Submissions are always stored in the database (`contact_messages` table):

```bash
bin/rails runner 'ContactMessage.order(created_at: :desc).limit(10).each { |m| puts [m.created_at, m.name, m.email, m.message].join(" | ") }'
```

Email notification is sent only when SMTP is configured via environment
variables in production:

| Variable | Purpose |
|---|---|
| `SMTP_ADDRESS` | SMTP host (enables mail delivery when set) |
| `SMTP_PORT` | Defaults to 587 |
| `SMTP_USER_NAME` / `SMTP_PASSWORD` | SMTP credentials |
| `CONTACT_EMAIL` | Where enquiries are sent (default `info@slimbytes.nl`) |
| `MAIL_FROM` | From address (default `noreply@slimbytes.nl`) |

The form includes a honeypot field; bot submissions are silently dropped.

## Before launch

- [ ] Review the Dutch copy in `config/locales/nl.yml`
- [ ] Replace the KvK placeholder (`KvK 00000000`) in the footer layout
- [ ] Confirm `info@slimbytes.nl` is the right contact address (layout, locales, mailer defaults)
- [ ] Verify the Aerdata project description in the locale files
- [ ] Set the SMTP environment variables on the server
