#include "fra/session_state.hpp"

namespace fra {

std::string_view to_string(SessionState state) noexcept {
    switch (state) {
    case SessionState::idle: return "idle";
    case SessionState::requesting_consent: return "requesting_consent";
    case SessionState::connecting: return "connecting";
    case SessionState::active: return "active";
    case SessionState::reconnecting: return "reconnecting";
    case SessionState::stopping: return "stopping";
    case SessionState::closed: return "closed";
    case SessionState::rejected: return "rejected";
    case SessionState::failed: return "failed";
    }
    return "unknown";
}

bool can_transition(SessionState from, SessionState to) noexcept {
    switch (from) {
    case SessionState::idle:
        return to == SessionState::requesting_consent;
    case SessionState::requesting_consent:
        return to == SessionState::connecting || to == SessionState::rejected ||
               to == SessionState::closed || to == SessionState::failed;
    case SessionState::connecting:
        return to == SessionState::active || to == SessionState::reconnecting ||
               to == SessionState::closed || to == SessionState::failed;
    case SessionState::active:
        return to == SessionState::reconnecting || to == SessionState::stopping ||
               to == SessionState::failed;
    case SessionState::reconnecting:
        return to == SessionState::active || to == SessionState::stopping ||
               to == SessionState::failed;
    case SessionState::stopping:
        return to == SessionState::closed || to == SessionState::failed;
    case SessionState::closed:
    case SessionState::rejected:
    case SessionState::failed:
        return false;
    }
    return false;
}

} // namespace fra
