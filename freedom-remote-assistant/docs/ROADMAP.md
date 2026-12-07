# План разработки

## Этап 0 — Bootstrap
- [x] Изолированный каталог проекта и CMake.
- [x] Отдельные executable targets Client / Host / Server.
- [x] Базовая state machine с тестом.
- [x] Первичная архитектура и модель безопасности.

## Этап 1 — Core и локальный прототип
- [ ] Протокольные типы и сериализация.
- [ ] Windows build pipeline x64.
- [ ] Host consent UI.
- [ ] Захват экрана через Desktop Duplication API.
- [ ] Локальный поток кадров Host -> Client.

## Этап 2 — Управление и сессия
- [ ] Ввод мыши/клавиатуры с разрешением control_input.
- [ ] Авторизация устройств и одноразовые session tickets.
- [ ] Аудит жизненного цикла сессии.

## Этап 3 — Связь
- [ ] Signalling service.
- [ ] P2P connectivity checks и NAT traversal.
- [ ] Собственный relay и fallback.
- [ ] TLS/AEAD, replay protection, rate limits.

## Этап 4 — Поддержка
- [ ] Передача файлов и clipboard с отдельным согласием.
- [ ] Multi-monitor, чат, качество/битрейт.
- [ ] UAC и явно настроенный unattended mode.

## Этап 5 — Production
- [ ] Admin panel, роли, инвентаризация устройств.
- [ ] Подписанные установщики и обновления.
- [ ] Нагрузочные, security и recovery тесты.
- [ ] Документация развёртывания.
