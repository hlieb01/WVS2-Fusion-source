//! WVS2 runtime core starter; game rules and persistence are intentionally not implemented.

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Tick(pub u64);

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct EntityId(pub u64);

#[derive(Debug, Default)]
pub struct World {
    tick: Tick,
}

impl Default for Tick {
    fn default() -> Self { Self(0) }
}

impl World {
    pub fn tick(&self) -> Tick { self.tick }

    /// Advance the deterministic simulation clock by one step.
    pub fn advance(&mut self) { self.tick.0 = self.tick.0.saturating_add(1); }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn advances_tick() {
        let mut world = World::default();
        world.advance();
        assert_eq!(world.tick(), Tick(1));
    }
}
