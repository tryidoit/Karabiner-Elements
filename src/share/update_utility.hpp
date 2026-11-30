#pragma once

#include "logger.hpp"
#include "monitor/configuration_monitor.hpp"
#include <cstdlib>
#include <pqrs/osx/workspace.hpp>
#include <string>

namespace krbn {
// Auto-update is removed in this fork.
// These functions are kept as no-ops so existing callers compile, and nothing
// here launches an updater or contacts any server.
class update_utility final {
public:
  static void check_for_updates_in_background() {}
  static void check_for_updates_stable_only() {}
  static void check_for_updates_with_beta_version() {}
};
} // namespace krbn
