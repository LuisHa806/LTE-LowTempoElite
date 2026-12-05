# LTE Control – Einrichtung
1. Neues Supabase-Projekt erstellen, setup.sql einmal im SQL Editor ausführen.
2. Discord OAuth in Supabase Auth aktivieren. Discord Client Secret ausschließlich im Supabase Dashboard speichern. Discord Callback URL aus Supabase übernehmen.
3. In Supabase Auth Redirect URLs https://luisha806.github.io/LTE-LowTempoElite/control/ und /control/index.html erlauben.
4. Nur Projekt-URL und Publishable/Anon Key in config.js eintragen.
5. Mitglieder melden sich mit Discord an; nicht freigeschaltete Konten sehen keine Daten. Owner muss die verifizierten Auth-UUIDs im SQL Editor manuell den Minecraft-Namen zuordnen und lte_members befüllen. Keine Freischaltung anhand eines frei änderbaren Discord-Namens.
6. Rollenänderungen und Zugriff mit mehreren Testkonten prüfen. Audit-Daten sind zunächst nur im SQL Editor sichtbar.
7. Keine echten internen Daten in das öffentliche GitHub-Repository schreiben.
Status: MVP-Frontend und SQL-Vorlage; Backend nicht bereitgestellt. PWA-Installation und OAuth noch nicht auf Geräten getestet. Weitere Module und öffentliche Mitglieder-Synchronisierung ausstehend.