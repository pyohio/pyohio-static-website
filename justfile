# PyOhio static website

_default:
    @just --list

# Start 2027 dev server with live reload (extra args passed to rockgarden, e.g. `just dev -p 8001`)
dev *ARGS:
    cd 2027 && rockgarden dev {{ARGS}}

# Start 2026 dev server with live reload
dev-2026 *ARGS:
    cd 2026 && rockgarden dev {{ARGS}}

# Build the 2027 and 2026 sites
build:
    cd 2027 && rockgarden build --clean
    cd 2026 && rockgarden build --clean

# Full production build (all years + 2026 + 2027)
build-prod: clean build
    mkdir -p ./public
    cp -r ./archive/20* ./public
    cp -r ./2026/_site ./public/2026
    cp -r ./2027/_site ./public/2027
    cp -rv ./netlify-static/* ./public/

# Rebuild 2027 theme CSS
theme-css:
    cd 2027/_themes/pyohio && npm run build:css

# Rebuild 2026 theme CSS
theme-css-2026:
    cd 2026/_themes/pyohio && npm run build:css

# Clean build output
clean:
    rm -rf public
    rm -rf 2026/_site
    rm -rf 2027/_site

# Fetch talks/speakers from PreTalx into 2026 content
pretalx-fetch *ARGS:
    uv run --project pyohio-cli pyohio pretalx fetch {{ARGS}}

# Generate per-page OpenGraph images for talks and speakers
og-generate *ARGS:
    uv run --project pyohio-cli pyohio og generate {{ARGS}}

# Render a single talk/speaker OG card to _og-templates/_preview.html
og-preview SLUG *ARGS:
    uv run --project pyohio-cli pyohio og preview {{SLUG}} {{ARGS}}

# Crop existing OG cards to 630x630 squares for social media (local-only)
og-square *ARGS:
    uv run --project pyohio-cli pyohio og square {{ARGS}}

# Generate 1920x1080 title slides for talks
slides-generate *ARGS:
    uv run --project pyohio-cli pyohio slides generate {{ARGS}}

# Render a single talk title slide to _slide-templates/_preview.html
slides-preview SLUG *ARGS:
    uv run --project pyohio-cli pyohio slides preview {{SLUG}} {{ARGS}}

# Render the solid-purple video-production frame (branding only)
slides-frame *ARGS:
    uv run --project pyohio-cli pyohio slides frame {{ARGS}}

# Populate the lightning-talks page from a text file (title-cased, randomized)
lightning-populate *ARGS:
    uv run --project pyohio-cli pyohio lightning populate {{ARGS}}
