#pragma once

#include <cstdint>
#include <initializer_list>

namespace esphome::cc1101_early_reset {

struct Module {
  uint8_t cs;    // chip select of the module, active low
  uint8_t gdo0;  // GDO0 of the module, data input of the transmitter
};

/// Resets all modules to IDLE and holds their GDO0 lines low with the internal pull-down resistors.
/// Runs before every other component. It waits at most 10 ms per module and never fails: a module that does not
/// answer is found later by the component "cc1101".
void reset_modules(uint8_t clk, uint8_t miso, uint8_t mosi, std::initializer_list<Module> modules);

}  // namespace esphome::cc1101_early_reset
