*** Settings ***
Library     Selenium2Library
Library     Collections
Resource    LoginKeyword.robot

*** Test Cases ***

# 1. Bejelentkezés ellenőrzése
Sikeres bejelentkezes ervenyes felhasznalonevvel es jelszoval
    Login with standard user
    Sleep    2s
    Element Should Be Visible    id:cars-navbarlink
    Sleep    2s
    Close Browser

Sikertelen bejelentkezes hibas jelszo eseten
    Login with invalid credentials    ${VALID_USER}    rossz_jelszo
    Element Should Be Visible    id:login-button
    Sleep    2s
    Close Browser

Sikertelen bejelentkezes nem letezo felhasznaloval
    Login with invalid credentials    senki_pali    ${VALID_PASS}
    Element Should Be Visible    id:login-button
    Sleep    2s
    Close Browser

Kotelezo mezok ellenorzese ures bejelentkezesi adatoknal
    Open Login Page
    Click Button    id:login-button
    Element Should Be Visible    id:login-button
    Sleep    2s
    Close Browser

Kijelentkezes utan vedett oldalak eleresenek tiltasa
    Login with standard user
    Logout process
    # Megpróbálunk visszamenni a garázsba manuális URL-lel
    Go To    ${URL}/dashboard.html
    # Az app visszadob a loginra (vagy nem engedi látni az adatokat)
    Element Should Be Visible    id:login-button
    Sleep    2s
    Close Browser

# 2. Új autó rögzítése
Sikeres uj auto felvitele
    Login with standard user
    Sleep    2s
    Click Element    id:home-cars-button
    Sleep    2s
    Click Element    class:add-button
    Input Text      id:licensePlate    aha999
    Input Text      id:brand           Pontiac
    Input Text      id:model           Aztek
    Click Element    class:submit-button
    # Ellenőrizzük, hogy a táblázatban megjelent-e
    Sleep    3s
    Page Should Contain    AHA 999
    Sleep    2s
    Close Browser

Kotelezo mezok ellenorzese mentes elott
    Login with standard user
    Sleep    2s
    Click Element    id:home-cars-button
    Sleep    2s
    Click Element    class:add-button
    # Üresen hagyjuk a mezőket
    Click Element    class:submit-button
    Element Should Be Visible    class:submit-button
    Sleep    2s
    Close Browser

Hibasan megadott rendszam formatum kezelese
    Login with standard user
    Sleep    4s
    Click Element    id:home-cars-button
    Sleep    2s
    Click Element    class:add-button
    Input Text      id:licensePlate    TUL-HOSSZU-RENDSZAM-12345
    Click Element    class:submit-button
    Element Should Be Visible    class:submit-button
    Sleep    2s
    Close Browser

# 3. Módosítás és törlés
Auto adatainak sikeres modositasa
    Login with standard user
    Sleep    4s
    Click Element    id:home-cars-button
    Sleep    2s
    # Az első autó módosítása gomb
    Click Element    xpath:(//button[contains(@class, 'edit-btn')])[1]
    Input Text       id:model    Frissitett Model
    Click Element    class:submit-button
    Page Should Contain    Frissitett Model
    Sleep    2s
    Close Browser

Torles megerosito ablakkal es megszakitasa
    Login with standard user
    Sleep    2s
    Click Element    id:home-cars-button
    Sleep    2s
    #scroll to the bottom of the page to make the delete button visible
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Click Element    xpath=/html/body/div/main/div/div[2]/div[11]/div[3]/button[2]
    Sleep    2s
    Handle Alert    action=DISMISS
    # Ellenőrizzük, hogy az autó még mindig a listában van
    Page Should Contain Element    xpath=/html/body/div/main/div/div[2]/div[11]/div[3]/button[2]
    Sleep    2s
    Close Browser

Torles veglegesitese
    Login with standard user
    Sleep    2s
    Click Element    id:home-cars-button
    Sleep    2s
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Click Element    xpath=/html/body/div/main/div/div[2]/div[11]/div[3]/button[2]
    Sleep    2s
    Handle Alert    action=Accept
    # Ellenőrizzük, hogy az autó még mindig a listában van
    Page Should Not Contain Element    xpath=/html/body/div/main/div/div[2]/div[11]/div[3]/button[2]
    Sleep    2s
    Close Browser