//! Delphi source generation and persistent native compiler service.
pub mod build;
pub mod emit;
mod state;
#[cfg(unix)]
pub mod worker;
#[cfg(windows)]
#[path = "worker_windows.rs"]
pub mod worker;
