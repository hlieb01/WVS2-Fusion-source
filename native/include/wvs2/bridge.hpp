#pragma once

#include <cstdint>

namespace wvs2 {

struct RuntimeStatus {
    std::uint32_t abi_version;
    std::uint32_t reserved;
};

// Stable C++ boundary placeholder. No original game hooks or binary addresses.
RuntimeStatus runtime_status() noexcept;

}  // namespace wvs2
