# FRA Wire Protocol — draft 0

Все сообщения control plane содержат:
- magic: `FRA1`
- protocol_major / protocol_minor
- message_type
- message_id
- session_id (nullable до создания сессии)
- payload_length (с жёстким лимитом)
- payload

## Черновые типы сообщений
- DEVICE_REGISTER / DEVICE_REGISTERED
- OPERATOR_AUTH / OPERATOR_AUTH_RESULT
- SESSION_REQUEST / SESSION_OFFER
- CONSENT_REQUIRED / CONSENT_GRANTED / CONSENT_REJECTED
- ICE_CANDIDATE / PATH_SELECTED
- RELAY_ALLOCATE / RELAY_READY
- SESSION_START / SESSION_STOP
- PERMISSION_UPDATE
- HEARTBEAT

## Важное
Это логическая спецификация, не окончательная бинарная сериализация. До сетевой реализации нужно утвердить формат (CBOR или protobuf), лимиты, совместимость версий и криптографический handshake. Не принимать произвольные десериализованные данные без валидации.
