#pragma once

#include <cstdint>
#include <string_view>

namespace fra {

enum class SessionState : std::uint8_t {
    idle,
    requesting_consent,
    connecting,
    active,
    reconnecting,
    stopping,
    closed,
    rejected,
    failed
};

[[nodiscard]] std::string_view to_string(SessionState state) noexcept;
[[nodiscard]] bool can_transition(SessionState from, SessionState to) noexcept;

} // namespace fra
