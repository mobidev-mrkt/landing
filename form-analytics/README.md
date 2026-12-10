# Happy path і Form Abandonment Rate для mobidev.biz

**Мета:** лідогенеруючі форми на корп-сайті працюють і не втрачають людей.
**Як міряємо:** кожен випадок, коли людина почала заповнювати форму і не відправила.
**Метрика:** Form Abandonment Rate (FAR).
**Регулярність:** автотест happy path щотижня + щомісячний розбір FAR.

Дані нижче зібрані з живого сайту 10.12.2026 (без реальних відправок).

---

## 1. Що є на сайті

WordPress + HubSpot Forms (портал `47062060`) + GTM `GTM-NRB3SR9`. Форми вантажаться ліниво (`hubspot-defer.js`), коли блок з формою наближається до екрана.

| Форма (GUID HubSpot) | Де стоїть | Поля, обовʼязкові* | Після відправки |
|---|---|---|---|
| `contact_us_page` (438b123e…) | /contact-us | Full Name*, Business Email*, Job Title, Company, Needs*, How did you hear*, файл, NDA, згода* | /thank-you |
| `contact_bottom` (e6c8e54b…) | головна, блог | Full Name*, Email*, Job Title*, How did you hear, Needs*, файл, згода* | /thank-you |
| `contact_service` (625045a8…) | сторінки послуг | Full Name*, Email*, Job Title, How did you hear, Needs*, файл, NDA, згода* | /thank-you |
| `webinar_access` (622ef348…) | /webinar/* | Name*, Email*, Company*, Job Title, згода на розсилку | інлайн-повідомлення |
| `newsletter` (e4164679…) | футер усіх сторінок | Email* | інлайн-повідомлення (не лід) |

## 2. Happy paths

Усі CTA, які я знайшов (`Contact us` у шапці, `Book a Call`, `Book a Strategy Session`, `Get an AI Development Estimate`, `Book a consultation`), ведуть на **/contact-us**. Отже це головний шлях.

1. **Головний:** будь-яка сторінка → CTA → /contact-us → форма → /thank-you
2. **Внизу сторінки:** головна / блог → форма `contact_bottom` → /thank-you
3. **Послуга:** /services/* → форма `contact_service` → /thank-you
4. **Вебінар:** /webinar/* → `Get Access` → повідомлення «лінк прийде на пошту» → лист

Що перевіряє автотест на кожному шляху (десктоп і мобільний):
сторінка відкривається → CTA у шапці веде на /contact-us → форма рендериться → обовʼязкові поля збігаються з еталоном → порожня відправка показує помилки → мінімальне заповнення відправляється в HubSpot → /thank-you відкривається.

**Результат прогону 10.12.2026: 10/10 шляхів проходять.** Форми працюють.

## 3. Що може відштовхувати людей (гіпотези, перевірити по FAR)

1. **Найважча форма стоїть на найважливішому кроці.** /contact-us: 9 полів, 5 обовʼязкових. Тільки тут обовʼязкове «How did you hear about us», і тільки тут увімкнено HubSpot CAPTCHA. Сюди ведуть усі CTA.
2. **CTA обіцяє одне, а відкривається інше.** «Book a Call» і «Book a Strategy Session» відкривають форму, а не календар. Людина, яка хотіла вибрати час, може піти.
3. **Різні правила в схожих формах.** Job Title обовʼязковий на головній і в блозі, а в інших формах ні. Варто вирівняти (краще зробити необовʼязковим).
4. **Мобільний /contact-us:** форма починається нижче першого екрана (верх ≈750 px при висоті екрана 664 px на iPhone 13). Над нею текст «як ми працюємо».
5. **Тиха втрата ліда через reCAPTCHA теми.** Скрипт `hubspot-recaptcha.js` при низькому score показує «Please try again later» і не відправляє форму. Зараз він вимкнений (`isCaptchaOn: false`, поріг 0.2). Якщо його увімкнуть, такі випадки ніхто не побачить. Трекінг нижче ловить їх як `form_blocked`.

Пункти 1–3 краще перевіряти A/B-тестом після того, як буде базовий FAR за 4 тижні.

## 4. Трекінг: що і як

Файл: [`gtm-form-abandonment.html`](gtm-form-abandonment.html). Тема сайту не змінюється, усе робиться в GTM.

Події в `dataLayer` (значення полів **не передаються**, лише назви полів, кількість і час):

| Подія | Коли |
|---|---|
| `form_view` | форма вперше на 50% видима |
| `form_start` | перший фокус або введення в будь-яке поле |
| `form_field_complete` | поле залишили заповненим (раз на поле) |
| `form_error` | HubSpot показав помилку валідації (`form_error_fields`) |
| `form_submit_attempt` | пройшла клієнтська валідація, пішла відправка |
| `form_submit_success` | HubSpot підтвердив відправку |
| `form_blocked` | reCAPTCHA теми заблокувала відправку |
| `form_abandon` | сторінку закрили / сховали після `form_start` без відправки |

Параметри: `form_name`, `form_id`, `form_is_lead`, `form_page`, `form_position`, `form_time_sec`, `form_first_field`, `form_last_field`, `form_fields_filled`, `form_fields_total`, `form_had_errors`, `form_error_fields`, `form_abandon_reason`.

### Налаштування в GTM (≈30 хв)

1. **Tag → Custom HTML** → вставити весь файл → Trigger **All Pages**.
2. **Variables → Data Layer Variable** для кожного параметра вище (`form_name`, `form_last_field` …).
3. **Trigger → Custom Event**, regex: `^form_(view|start|error|submit_attempt|submit_success|blocked|abandon)$`.
   `form_field_complete` — окремим тегом, тільки якщо потрібна детальна воронка полів (багато подій).
4. **Tag → GA4 Event**, Event name = `{{Event}}`, параметри = змінні з п. 2.
5. **GA4 → Admin → Custom definitions:** зареєструвати `form_name`, `form_last_field`, `form_error_fields`, `form_page`, `form_abandon_reason` як event-scoped dimensions, `form_time_sec` і `form_fields_filled` — як metrics.
6. Preview у GTM: заповнити й закинути форму на /contact-us → в Tag Assistant видно `form_start` → `form_abandon`.
7. Якщо на сайті є consent mode, тег іде в категорію analytics.

Якщо в контейнері вже є тег, який шле «generate_lead» на `onFormSubmitted`, його залишаємо: `form_submit_success` йому не заважає.

## 5. Метрика

**Form Abandonment Rate (по кожній формі)**

```
FAR = 1 − form_submit_success / form_start
```

Рахуємо по користувачах (Total users з подією), не по подіях, щоб повторні старти не роздували число.

Допоміжні:

| Метрика | Формула | Що показує |
|---|---|---|
| Start rate | form_start / form_view | форма не чіпляє (текст, CTA, довжина на вигляд) |
| Error rate | form_error / form_start | плутані поля або жорстка валідація |
| Error → abandon | abandon з `form_had_errors=true` / усі abandon | люди йдуть саме через помилки |
| Silent loss | form_blocked + (submit_attempt − submit_success) | ліди, втрачені технічно |

**Орієнтири** (B2B-форми зв'язку, перевірити на своїх даних): FAR 60–80% типовий, нижче 50% — добре. Головне — динаміка своєї цифри, а не галузеве середнє.

**Сигнали тривоги:**
- `form_submit_success` = 0 за добу на `contact_us_page` при звичайному трафіку
- `form_blocked` > 0
- FAR форми виріс більш ніж на 10 п.п. тиждень до тижня
- одне поле — `form_last_field` у > 30% abandon

### Звіт у GA4 (Explore → Funnel exploration)

Кроки: `form_view` → `form_start` → `form_submit_attempt` → `form_submit_success`, breakdown `form_name`, відкрита воронка.
Друга вкладка (Free form): подія `form_abandon`, рядки `form_name` × `form_last_field`, значення Event count. Звідси видно, на якому полі зупиняються.

## 6. Регулярність

| Коли | Що | Хто |
|---|---|---|
| щопонеділка, автоматично | `tests/happy-path.js` (GitHub Actions) | GitHub шле лист при падінні тому, хто останнім змінював розклад |
| після кожної зміни форми в HubSpot або теми | той самий тест вручну | хто змінював |
| щомісяця | розбір FAR: воронка, топ полів abandon, помилки, `form_blocked` | маркетинг |
| щокварталу | рішення по формах (прибрати поле, CTA, A/B) | маркетинг + веб |

### Автотест

```bash
cd form-analytics && npm install && npx playwright install chromium
```

```bash
npm test
```

Тест **не створює лідів**: запит у HubSpot перехоплюється і отримує фейкову відповідь. Еталон обовʼязкових полів записаний у `PATHS` у `tests/happy-path.js`. Якщо форму змінили навмисно, онови еталон там само.

Щотижневий запуск: `.github/workflows/form-happy-path.yml` (понеділок, 07:17 UTC). GitHub запускає розклад тільки з default-гілки, тож він стартує після мерджу.

Що ще не покрито автотестом і варто раз на місяць перевірити руками (з тестовою поштою, з позначкою в HubSpot):
- справжня відправка доходить у HubSpot, контакт створюється з правильним джерелом, сповіщення приходить сейлзам;
- лист з лінком на вебінар приходить;
- завантаження файлу в формі.
