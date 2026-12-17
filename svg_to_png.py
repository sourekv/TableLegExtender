# Prevede nakresy SVG v projektu na PNG (2x zvetseni), pres Edge/Chromium (Playwright).
from pathlib import Path
from playwright.sync_api import sync_playwright

here = Path(__file__).parent
files = ["slide_gauge_placement.svg", "drill_jig_placement.svg"]
with sync_playwright() as p:
    try:
        browser = p.chromium.launch()
    except Exception:
        browser = p.chromium.launch(channel="msedge")
    page = browser.new_page(device_scale_factor=2)
    for name in files:
        svg = here / name
        page.goto(svg.as_uri())
        el = page.locator("svg")
        el.screenshot(path=str(svg.with_suffix(".png")))
        print("ok", svg.with_suffix(".png").name)
    browser.close()
