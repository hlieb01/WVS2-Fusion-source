#include "wvs2/bridge.hpp"

namespace wvs2 {

RuntimeStatus runtime_status() noexcept {
    return RuntimeStatus{1, 0};
}

}  // namespace wvs2
