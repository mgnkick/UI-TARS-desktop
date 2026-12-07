#include "fra/session_state.hpp"
#include <cstdlib>
#include <iostream>

int main() {
    using fra::SessionState;
    if (!fra::can_transition(SessionState::idle, SessionState::requesting_consent)) {
        std::cerr << "idle must request consent\n";
        return EXIT_FAILURE;
    }
    if (fra::can_transition(SessionState::idle, SessionState::active)) {
        std::cerr << "idle must not jump directly to active\n";
        return EXIT_FAILURE;
    }
    if (!fra::can_transition(SessionState::requesting_consent, SessionState::rejected)) {
        std::cerr << "consent request must be rejectable\n";
        return EXIT_FAILURE;
    }
    if (fra::can_transition(SessionState::closed, SessionState::active)) {
        std::cerr << "closed session must be terminal\n";
        return EXIT_FAILURE;
    }
    return EXIT_SUCCESS;
}
