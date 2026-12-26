//! Capability registry, aspect-ratio clamping, and exponential backoff helpers
//! for multi-model AI video and image workflows.
//!
//! Built alongside [EveryGenAI Studio](https://everygenai.studio/)
//! ([AI Video Hub](https://everygenai.studio/video) · [AI Image Hub](https://everygenai.studio/image) ·
//! [Image-to-Video](https://everygenai.studio/video/image-to-video) · [GPT Image 2](https://everygenai.studio/image/gpt-image-2)).
//!
//! *Independent utility library, not affiliated with Everygen (`everygen.ai`).*

/// Supported output modalities.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Modality {
    Image,
    Video,
}

/// Clamps a requested aspect ratio against the supported ratios of a given engine.
pub fn clamp_aspect_ratio<'a>(engine_id: &str, requested: &'a str) -> &'a str {
    let allowed: &[&str] = match engine_id {
        "veo-3-1" => &["16:9", "9:16"],
        "kling-4-5" | "seedance-2-6" => &["16:9", "9:16", "1:1"],
        _ => &["1:1", "16:9", "9:16", "4:3", "3:4"],
    };
    if allowed.contains(&requested) {
        requested
    } else {
        allowed[0]
    }
}

/// Computes capped exponential polling backoff in milliseconds for async video jobs.
pub fn backoff_delay_ms(attempt: u32) -> u64 {
    let factor = 1.42_f64.powi(attempt.min(12) as i32);
    let raw = (1400.0 * factor).round() as u64;
    raw.min(10_000)
}
