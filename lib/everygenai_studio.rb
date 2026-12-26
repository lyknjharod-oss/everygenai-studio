# frozen_string_literal: true

# Capability registry and async polling helpers for multi-model AI media workflows.
# Reference workspace: https://everygenai.studio/
module EverygenaiStudio
  VERSION = "0.1.0"

  ENGINES = {
    "gpt-image-2" => { modality: :image, ratios: %w[1:1 16:9 9:16 4:3 3:4], max_refs: 4 },
    "nano-banana-pro" => { modality: :image, ratios: %w[1:1 16:9 9:16 4:3 3:4], max_refs: 4 },
    "veo-3-1" => { modality: :video, ratios: %w[16:9 9:16], max_refs: 2, durations: [5, 8] },
    "kling-4-5" => { modality: :video, ratios: %w[16:9 9:16 1:1], max_refs: 1, durations: [5, 10] },
    "seedance-2-6" => { modality: :video, ratios: %w[16:9 9:16 1:1], max_refs: 2, durations: [5, 10] }
  }.freeze

  def self.normalize_job(engine:, aspect_ratio: "16:9", duration_sec: nil, reference_urls: [])
    spec = ENGINES.fetch(engine.to_s) { raise ArgumentError, "Unknown engine: #{engine}" }
    ratio = spec[:ratios].include?(aspect_ratio) ? aspect_ratio : spec[:ratios].first
    refs = Array(reference_urls).first(spec[:max_refs])
    dur = if spec[:modality] == :video && spec[:durations]
            spec[:durations].include?(duration_sec) ? duration_sec : spec[:durations].first
          end
    { engine: engine.to_s, modality: spec[:modality], aspect_ratio: ratio, duration_sec: dur, reference_urls: refs }
  end

  def self.backoff_delay_ms(attempt, base_ms: 1400, max_ms: 10_000)
    raw = (base_ms * (1.42**[attempt.to_i, 0].max)).round
    [raw, max_ms].min
  end
end
