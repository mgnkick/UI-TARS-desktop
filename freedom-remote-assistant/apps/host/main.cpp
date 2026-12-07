#include "fra/session_state.hpp"
#include <iostream>

int main() {
    std::cout << "Freedom Remote Assistant Host (bootstrap)\n"
              << "Remote sessions require explicit user consent.\n"
              << "Session state: " << fra::to_string(fra::SessionState::idle) << '\n';
    return 0;
}
