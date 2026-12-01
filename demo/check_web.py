from pathlib import Path
from playwright.sync_api import expect, sync_playwright

with sync_playwright() as playwright:
    browser = playwright.chromium.launch(executable_path="/usr/bin/chromium", chromium_sandbox=True)
    page = browser.new_page()
    page.goto(Path(__file__).with_name("index.html").resolve().as_uri())
    expect(page).to_have_title("Prueba local de Codex")
    page.get_by_role("button", name="Comprobar interacción").click()
    expect(page.locator("output")).to_have_text("Interacción verificada")
    browser.close()

print("Navegación e interacción verificadas")
