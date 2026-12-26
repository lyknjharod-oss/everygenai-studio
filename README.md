# EveryGenAI Studio Workflow Utilities (`everygenai_studio`)

Lightweight, zero-dependency validation and polling helpers for multi-model AI video and image generation pipelines, built alongside [EveryGenAI Studio](https://everygenai.studio/).

> **Note**: EveryGenAI Studio ([https://everygenai.studio/](https://everygenai.studio/)) is an independent all-in-one AI video, image, and audio studio and is not affiliated with Everygen (`everygen.ai`).

## Features

- Capability descriptors for multi-model video & image generation (`16:9`, `9:16`, `1:1`, `4:3`, `3:4`)
- Automatic aspect-ratio and reference-image count clamping when switching models
- Jittered exponential backoff calculator for asynchronous video rendering jobs

## Quick Usage (Ruby)

```ruby
require "everygenai_studio"

draft = EverygenaiStudio.normalize_job(
  engine: "veo-3-1",
  aspect_ratio: "16:9",
  duration_sec: 5,
  reference_urls: ["https://everygenai.studio/og.jpeg"]
)
puts draft[:aspect_ratio] # => "16:9"
```

## Live Web Workspaces & References

- **EveryGenAI Studio Home**: [https://everygenai.studio/](https://everygenai.studio/)
- **AI Video Generation Hub**: [https://everygenai.studio/video](https://everygenai.studio/video)
- **Image-to-Video Animator**: [https://everygenai.studio/video/image-to-video](https://everygenai.studio/video/image-to-video)
- **Text-to-Video Workspace**: [https://everygenai.studio/video/text-to-video](https://everygenai.studio/video/text-to-video)
- **Veo 3.1 Video Workspace**: [https://everygenai.studio/video/veo-3-1](https://everygenai.studio/video/veo-3-1)
- **AI Image Creation Hub**: [https://everygenai.studio/image](https://everygenai.studio/image)
- **GPT Image 2 Workspace**: [https://everygenai.studio/image/gpt-image-2](https://everygenai.studio/image/gpt-image-2)
- **Nano Banana Pro Workspace**: [https://everygenai.studio/image/nano-banana-pro](https://everygenai.studio/image/nano-banana-pro)

## License

MIT License.
