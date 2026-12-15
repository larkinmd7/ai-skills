# AI Skills • 20 навыков для персонального агента

Передайте агенту ссылку на эту страницу и одну фразу.

> Установи все навыки из этого репозитория для себя по README. Сохрани существующие настройки. Проверь установку и покажи, как запустить утренний чекап.

## Инструкция агенту

Если прислали одну ссылку без задачи, уточни намерение. При просьбе установить пакет действуй самостоятельно.

1. Определи свою среду. Склонируй текущий репозиторий в новую временную папку и перейди в корень. Проверь состав и прочитай [установщик](install.sh). При установке не подключай аккаунты и не читай пользовательские данные.
2. Для Codex выполни `sh install.sh codex`, для Claude Code — `sh install.sh claude`. Нужны Git и POSIX shell. Скрипт копирует каталоги в `~/.agents/skills` или `~/.claude/skills` соответственно. Если shell недоступен, скопируй каждый каталог из skills целиком в поддерживаемый каталог навыков, сохраняя вложенные файлы и права. Если агент работает только в чате, сообщи об ограничении постоянной установки.
3. Проверь все 20 файлов SKILL.md и совпадение содержимого каталогов. Скрипт оставляет имеющиеся версии на месте. При различиях он возвращает код 1 и перечисляет пропуски. Если Superpowers уже подключён плагином, проверь дубли перед копированием и используй одну версию. Не отключай плагины самостоятельно.
4. Сообщи, что установлено, что пропущено и где лежат файлы. Предложи открыть новую сессию и вызвать «Утренний чекап». Проверяй доступ к сервисам только при запуске соответствующего навыка. Для удаления убирай только добавленные этим запуском копии после проверки локальных изменений.

## С чего начать

| Навык | Пример запроса |
|---|---|
| [Daily Check](skills/daily-check/SKILL.md) | Что сегодня главное, к каким встречам подготовиться и кому я ещё должен ответить? |
| [Weekly Check](skills/weekly-check/SKILL.md) | Сверь неделю с целями и помоги выбрать три результата следующей недели. Оставь 40% времени свободными. |
| [Яндекс.Метрика](skills/yandex-metrika/SKILL.md) | Почему стало меньше заявок? Сравни две полные недели по каналам и страницам входа. |
| [amoCRM](skills/amocrm/SKILL.md) | Покажи сделки без следующего шага и просроченные задачи по менеджерам. |
| [Наставник](skills/mentor/SKILL.md) | Сыграй покупателя, которому дорого. Через два ответа дай разбор и повтори сложный момент. |
| [Superpowers](skills/using-superpowers/SKILL.md) | Помоги уточнить идею функции, составить план, написать тесты и проверить результат. |

### Как чекап подстраивается под вас

При первом запуске агент ищет доступную почту, календарь, мессенджеры и записи звонков Granola или аналога. Он сверяет договорённости с последующими ответами и отличает назначенные встречи от состоявшихся. При нехватке доступа предложит подключение или выгрузку и укажет ограничения. С вашего согласия запомнит предпочтения в личной памяти, если среда её поддерживает.

Навыки содержат инструкции для агента. Подключения к сервисам, разрешения и расписания в комплект не входят. Чекапы работают по запросу. Приватный дневник можно вести вне репозитория. Наставник объединяет пять сценариев в одном навыке, [первоисточники](skills/mentor/SOURCES.md) указаны отдельно.

### Superpowers

Включены 15 навыков из [obra/superpowers v7.1.0](https://github.com/obra/superpowers/tree/v7.1.0/skills) по [лицензии MIT](LICENSE-Superpowers). В комплекте только каталоги навыков без плагинных хуков. Некоторые сценарии требуют поддержки субагентов или локальных инструментов. Входной навык using-superpowers задаёт общий порядок выбора навыков в новых диалогах.

- [brainstorming](skills/brainstorming/SKILL.md)
- [diagnosing-superpowers](skills/diagnosing-superpowers/SKILL.md)
- [dispatching-parallel-agents](skills/dispatching-parallel-agents/SKILL.md)
- [executing-plans](skills/executing-plans/SKILL.md)
- [finishing-a-development-branch](skills/finishing-a-development-branch/SKILL.md)
- [receiving-code-review](skills/receiving-code-review/SKILL.md)
- [requesting-code-review](skills/requesting-code-review/SKILL.md)
- [subagent-driven-development](skills/subagent-driven-development/SKILL.md)
- [systematic-debugging](skills/systematic-debugging/SKILL.md)
- [test-driven-development](skills/test-driven-development/SKILL.md)
- [using-git-worktrees](skills/using-git-worktrees/SKILL.md)
- [using-superpowers](skills/using-superpowers/SKILL.md)
- [verification-before-completion](skills/verification-before-completion/SKILL.md)
- [writing-plans](skills/writing-plans/SKILL.md)
- [writing-skills](skills/writing-skills/SKILL.md)
