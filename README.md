# Deník práce

Lehká osobní webová aplikace bez externích knihoven. Cloudové ukládání běží v existujícím projektu Supabase `asistent`; pro lokální rychlou obnovu zůstává kopie v `localStorage`.

## Spuštění

Ve složce projektu spusťte:

```powershell
python -m http.server 8000
```

Pak otevřete <http://localhost:8000>. Server ukončíte pomocí `Ctrl+C`.

## Přístup odkudkoliv

Aplikace je připravená pro nasazení na Netlify jako statický web (nastavení je v `netlify.toml`). Po nasazení dostanete veřejnou adresu `https://…netlify.app`, kterou lze otevřít na počítači i telefonu. Nasazení:

1. Nahrajte projekt do vlastního GitHub repozitáře.
2. Na Netlify zvolte **Add new site → Import an existing project**, připojte repozitář a potvrďte nasazení. `netlify.toml` nastaví build automaticky.
3. V Supabase v **Authentication → URL Configuration** nastavte veřejnou adresu webu jako **Site URL** a přidejte ji mezi **Redirect URLs**. Pro lokální vývoj ponechte také `http://localhost:8000/**`.
4. Otevřete veřejnou adresu a přihlaste se stejným účtem. Data se načtou z cloudu.

Změny aplikace se po každém pushi do připojené GitHub větve na Netlify znovu nasadí. Veřejný web neznamená veřejná data: přístup k datům dál řídí přihlášení a RLS v Supabase. Před publikováním zkontrolujte, že v repozitáři není žádný tajný klíč; `supabase-config.js` obsahuje pouze veřejný publishable klíč.

## Cloud a přihlášení

Při prvním otevření vytvořte účet nebo se přihlaste. Aplikace synchronizuje stav pracovního prostoru do řádku `public.personal_app_state` v databázi. Přístup chrání Supabase Auth a RLS policy, která povoluje účtu pouze jeho vlastní řádek. Při prvním přihlášení se případná lokální data přenesou do cloudové databáze. Historie výpočtů a složky v **Moje úkoly** se ukládají společně s projekty. Pro přihlášení na jiném zařízení použijte stejný účet.

## Kalkulačka

Modul obsahuje obsah a obvod obdélníku, čtverce, kruhu a trojúhelníku, dále objem a povrch kvádru a válce. Elektrická část počítá Ohmův zákon pro stejnosměrné obvody a vztahy napětí, proudu, činného a zdánlivého příkonu pro jednofázové a vyvážené třífázové obvody. Každý výpočet zobrazí vzorec i výsledek; posledních 20 výpočtů zůstává v historii.

## Moje úkoly

V samostatné záložce lze vytvořit složku pro zakázku nebo pracoviště, přidávat do ní vlastní sekce a do nich odškrtávací položky. Počet hotových položek se zobrazuje u každé složky i sekce.

Veřejný Supabase publishable klíč je v `supabase-config.js`; klíč `service_role` v aplikaci není a nesmí se do ní přidávat. Schéma je uložené v `supabase/migrations/20270101093000_create_personal_app_state.sql`.

## Import a soukromí

Textový seznam lze vložit přímo do projektu; aplikace jej rozdělí po řádcích, čárkách nebo střednících a před uložením zobrazí ke kontrole. Fotografie lze pořídit nebo vybrat z telefonu a připojit k projektu či účtence. OCR není nakonfigurované, proto se obsah fotografie nepřepisuje automaticky. Údaje z účtenky zůstávají neověřené, dokud je uživatel sám nedoplní. Projekt ani fotografie se neposílají do žádné chatové služby.

Cloud je hlavní zdroj dat, lokální kopie pomáhá s rychlým zobrazením na tomto zařízení. Při ukládání účtenek a fotek se jejich zmenšené náhledy ukládají společně se stavem projektu v databázovém JSON dokumentu.
