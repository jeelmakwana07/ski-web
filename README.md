# SKI Company Inquiry Management — Flask Website

This project converts the Tkinter SKI desktop application into a responsive website using Flask, Jinja templates, HTML, CSS and JavaScript. It reuses the product/service catalogue generators, catalogue data shape, Gemini helper logic, and the same MySQL database/table names from the supplied Python source.

## Included features

- Responsive dashboard with inquiry totals and recent activity.
- Create, edit, view, search/filter and delete company inquiries.
- Product/service inquiry type, inquiry date, company/contact details, requirement text, source tracking and optional profile image upload.
- Existing MySQL databases: `practice_db`, `ski_products_db`, and `ski_services_db`.
- Product and service catalogue browser with search and inquiry links.
- Statistics for inquiry type, source and monthly activity.
- SKI catalogue assistant: uses the original Gemini helper logic when `GEMINI_API_KEY` is configured; otherwise it uses a local catalogue search fallback.
- Original catalogue rows are seeded with `INSERT IGNORE`; existing catalogue rows are not overwritten.

## Requirements

- Python 3.10+
- MySQL Server 8.0+ (or compatible server supporting JSON columns)
- A MySQL account allowed to create databases and tables on first run.

## Run on Linux Mint / Ubuntu

1. Extract this folder somewhere convenient.
2. Open a terminal inside the `ski_web` folder.
3. Copy `.env.example` to `.env` and enter your MySQL connection details. Use the MySQL account that has access to the existing SKI databases. Do not share the `.env` file.
4. Run:

   ```bash
   ./run.sh
   ```

5. On first run, the script creates a virtual environment and installs dependencies. If it only creates `.env`, edit `.env` and run `./run.sh` again.
6. Open **http://127.0.0.1:5000** in Chrome or another browser.

The first database initialization may take a little time because it inserts any missing generated catalogue entries. Existing inquiry records and catalogue rows are preserved.

## Gemini assistant (optional)

Set `GEMINI_API_KEY` in `.env` to enable Gemini answers. If no key is provided, the assistant remains available and answers using local catalogue matching.

## Important security notes before deployment

- The default configuration binds to `127.0.0.1`, so the site is only reachable from the same computer. Keep it this way for local use.
- Before hosting publicly, set a strong random `FLASK_SECRET_KEY`, use a production WSGI server (such as Gunicorn), configure HTTPS, and restrict database permissions/network access.
- Do not set `FLASK_DEBUG=1` on a public server.
- Add authentication and role-based access before exposing customer contact details to a wider network. The supplied desktop application did not include a login workflow, so this conversion does not invent one.
- Customer images and contact information are stored in the existing MySQL database. Protect database backups and credentials.

## Project layout

```text
ski_web/
├── app.py
├── requirements.txt
├── .env.example
├── run.sh
├── README.md
├── templates/
│   ├── base.html
│   ├── dashboard.html
│   ├── inquiries.html
│   ├── inquiry_form.html
│   ├── inquiry_detail.html
│   ├── catalogue.html
│   ├── statistics.html
│   ├── assistant.html
│   └── error.html
└── static/
    ├── style.css
    └── app.js
```

The web form also includes a catalogue-match helper for the typed requirement and a profile-image duplicate check against previously saved inquiry image hashes. A matching profile check displays the existing inquiry link; it does not silently overwrite an existing record.
